using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_SpecificationList : System.Web.UI.Page
{

    

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

    void FillGrid()
    {
        mycon();
        cmd = new SqlCommand("Select * from SpecificationTypeTBL", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        SpecificationTypeGridView.DataSource = ds;
        SpecificationTypeGridView.DataBind();
        con.Close();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();


        }
    }
    protected void SpecificationTypeGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteBtn")
        {
            string id = e.CommandArgument.ToString();


            mycon();
            cmd = new SqlCommand("Delete From SpecificationTypeTBL where SpecificationID=@SId ", con);

            cmd.Parameters.AddWithValue("@SId", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGrid();
        }
    }
}