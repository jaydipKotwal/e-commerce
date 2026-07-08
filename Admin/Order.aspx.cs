using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Order : System.Web.UI.Page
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

    void FillOrder()
    {
        mycon();

        cmd = new SqlCommand("select * from OrderTbl ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        AreaGridView.DataSource = ds;
        AreaGridView.DataBind();
        con.Close();


        //mycon();
        //cmd = new SqlCommand("Select * from BrandTbl", con);
        //da = new SqlDataAdapter(cmd);
        //ds = new DataSet();
        //da.Fill(ds);
        //BrandGridView.DataSource = ds;
        //BrandGridView.DataBind();
        //con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        FillOrder();
    }
}