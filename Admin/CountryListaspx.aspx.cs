using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class Admin_CountryListaspx : System.Web.UI.Page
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
        cmd = new SqlCommand("Select * from CountryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridviewCountry.DataSource = ds;
        GridviewCountry.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();
        }
    }
    protected void GridviewCountry_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName=="DeltBtn")
        {
            string id = e.CommandArgument.ToString();
            mycon();

            cmd = new SqlCommand("Delete from CountryTbl where CountryId=@couId", con);
            cmd.Parameters.AddWithValue("@couId", id);
            cmd.ExecuteNonQuery();
            FillGrid();
            con.Close();
        }
    }
}