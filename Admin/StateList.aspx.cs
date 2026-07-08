using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class Admin_StateList : System.Web.UI.Page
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
        cmd = new SqlCommand("select st.*,coun.CountryName from StateTbl as st join CountryTbl as coun on coun.CountryId=st.CountryId", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        StatGridView.DataSource = ds;
        StatGridView.DataBind();
        con.Close();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();
        }
    }
    protected void StatGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DelteBtn")
        {
            string id = e.CommandArgument.ToString();

            mycon();
            cmd = new SqlCommand("Delete From StateTbl where StateId=@stId ", con);
            cmd.Parameters.AddWithValue("@stId", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGrid();
        }
    }
}