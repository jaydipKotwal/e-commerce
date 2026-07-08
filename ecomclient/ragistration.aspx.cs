using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_ragistration : System.Web.UI.Page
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

    void countryFill()
    {
        mycon();
        cmd = new SqlCommand("select * from CountryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        country.DataSource = ds;
        country.DataTextField = "CountryName";
        country.DataValueField = "CountryId";
        country.DataBind();
        con.Close();
        country.Items.Insert(0, "--------Select Value-------");
        country.Items[0].Value = "";
        con.Close();

    }

    void stateFill()
    {
        mycon();
        cmd = new SqlCommand("select * from StateTbl where CountryId=@conid ", con);
        cmd.Parameters.AddWithValue("@conid", country.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        state.DataSource = ds;
        state.DataTextField = "StateName";
        state.DataValueField = "StateId";
        state.DataBind();
        con.Close();
        state.Items.Insert(0, "--------Select Value-------");
        state.Items[0].Value = "";
        con.Close();

    }

    void cityFill()
    {
        mycon();
        cmd = new SqlCommand("select * from CityTBl where StateId=@stId ", con);
        cmd.Parameters.AddWithValue("@stId", state.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        City.DataSource = ds;
        City.DataTextField = "CityName";
        City.DataValueField = "CountryId";
        City.DataBind();
        con.Close();
        City.Items.Insert(0, "--------Select Value-------");
        City.Items[0].Value = "";
        con.Close();

    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            countryFill();
        }
    }
    protected void Registration_Click(object sender, EventArgs e)
    {
        string uertype = "Null";
        int verfy = 0;
        string status = "deafult";
        mycon();

        cmd = new SqlCommand("Insert into UserTbl values(@uerTy,@Name,@emale,@Pass,@Mobi,@Gend,@Cit,@stat,@coun,@verfy,@starus,@end)", con);
        cmd.Parameters.AddWithValue("@uerTy", uertype);
        cmd.Parameters.AddWithValue("@Name", UserName.Text);
        cmd.Parameters.AddWithValue("@emale", Email.Text);
        cmd.Parameters.AddWithValue("@Pass", Password.Text);
        cmd.Parameters.AddWithValue("@Mobi", PhoneNumber.Text);

        if (rbMale.Checked == true)
        {
            cmd.Parameters.AddWithValue("@Gend", "Male");

        }
        else if (rbFemale.Checked == true)
        {
            cmd.Parameters.AddWithValue("@Gend", "Female");

        }
        else if (rbOthers.Checked == true)
        {
            cmd.Parameters.AddWithValue("@Gend", "Other");

        }
        cmd.Parameters.AddWithValue("@Cit", City.Text);
        cmd.Parameters.AddWithValue("@stat", state.Text);
        cmd.Parameters.AddWithValue("@coun", country.Text);
        cmd.Parameters.AddWithValue("@verfy", verfy);
        cmd.Parameters.AddWithValue("@starus", status);


        cmd.Parameters.AddWithValue("@end", DateTime.Now.ToString());
        cmd.ExecuteNonQuery();
        con.Close();

        Response.Write("<script>alert('ragistration sucssufully')</script>");
        Response.Redirect("Login.aspx");

    }
    protected void country_SelectedIndexChanged(object sender, EventArgs e)
    {
        stateFill();
    }
    protected void state_SelectedIndexChanged(object sender, EventArgs e)
    {
        cityFill();
    }
}