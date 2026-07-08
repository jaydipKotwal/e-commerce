using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class ecomclient_AddressFrom : System.Web.UI.Page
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

    void countydropfill()
    {
        mycon();
        cmd = new SqlCommand("select * from CountryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ddlCountry.DataSource = ds;
        ddlCountry.DataTextField = "CountryName";
        ddlCountry.DataValueField = "CountryId";
        ddlCountry.DataBind();


        con.Close();
    }

    void Statedropfill()
    {
        mycon();
        cmd = new SqlCommand("select * from StateTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ddlState.DataSource = ds;
        ddlState.DataTextField = "StateName";
        ddlState.DataValueField = "StateId";
        ddlState.DataBind();


        con.Close();
    }

    void Citydropfill()
    {
        mycon();
        cmd = new SqlCommand("select * from CityTBl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ddlCity.DataSource = ds;
        ddlCity.DataTextField = "CityName";
        ddlCity.DataValueField = "CityId";
        ddlCity.DataBind();


        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        countydropfill();
        Statedropfill();
        Citydropfill();
    }
    protected void btnSave_Click(object sender, EventArgs e)
    {
        mycon();

        if (Session["User"] != null)
        {
            cmd = new SqlCommand("Insert Into ShippingTbl values(@Uid,@nm,@mb,@amb,@addr,@Loca,@Land,@pin,@coun,@sts,@city,@addrtype) ", con);
            cmd.Parameters.AddWithValue("@Uid", Session["User"]);
            cmd.Parameters.AddWithValue("@nm", txtFirstName.Text);
            cmd.Parameters.AddWithValue("@mb", txtPhone.Text);
            cmd.Parameters.AddWithValue("@amb", txtAltMobile.Text);
            cmd.Parameters.AddWithValue("@addr", txtAddress.Text);
            cmd.Parameters.AddWithValue("@Loca", txtLocality.Text);
            cmd.Parameters.AddWithValue("@Land", txtLandmark.Text);
            cmd.Parameters.AddWithValue("@pin", txtZip.Text);
            cmd.Parameters.AddWithValue("@coun", ddlCountry.Text);
            cmd.Parameters.AddWithValue("@sts", ddlState.Text);
            cmd.Parameters.AddWithValue("@city", ddlCity.Text);

            if (rblType.SelectedValue == "Home")
            {
                cmd.Parameters.AddWithValue("@addrtype", "Home");

            }
            else if (rblType.SelectedValue == "Office")
            {
                cmd.Parameters.AddWithValue("@addrtype", "Office");

            }
            cmd.ExecuteNonQuery();  
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
       



        con.Close();

    }
}