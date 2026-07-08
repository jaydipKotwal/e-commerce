using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_CategoryList : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();


    }

    void FillGrid()
    {
        mycon();
        cmd = new SqlCommand("Select * from CategoryTBL", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridViewCategory.DataSource = ds;
        GridViewCategory.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();
        }



    }
    protected void GridViewCategory_RowCommand(object sender, GridViewCommandEventArgs e)
    {

        if (e.CommandName == "Del")
        {
            string id = e.CommandArgument.ToString();
            mycon();

            cmd = new SqlCommand("Delete From CategoryTBL where CategoryId=@cid", con);
            cmd.Parameters.AddWithValue("@cid", id);
            cmd.ExecuteNonQuery();
            con.Close();

            FillGrid();
        }
    }
}