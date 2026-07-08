using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_CityForm : System.Web.UI.Page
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
    void CountryDropFill()
    {
        mycon();
        cmd = new SqlCommand("Select * from CountryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropcoutry.DataSource = ds;
        Dropcoutry.DataTextField = "CountryName";
        Dropcoutry.DataValueField = "CountryId";
        Dropcoutry.DataBind();
        con.Close();
        Dropcoutry.Items.Insert(0, "--------Select Value-------");
        Dropcoutry.Items[0].Value = "";
    }

    void StateDropFill()
    {
        mycon();
        cmd = new SqlCommand("Select * from StateTbl where CountryId=@cId ", con);
        cmd.Parameters.AddWithValue("@cId", Dropcoutry.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        txtstate.DataSource = ds;
        txtstate.DataTextField = "StateName";
        txtstate.DataValueField = "StateId";
        txtstate.DataBind();
        con.Close();
        txtstate.Items.Insert(0, "--------Select Value-------");
        txtstate.Items[0].Value = "";

       
       
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            CountryDropFill();

            if (Request.QueryString["CityId"] != null)
            {

                mycon();

                cmd = new SqlCommand("select * from CityTBl where CityId=@Cid", con);
                cmd.Parameters.AddWithValue("@Cid", Request.QueryString["CityId"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    Dropcoutry.Text = ds.Tables[0].Rows[0]["CountryId"].ToString();
                    txtstate.Text = ds.Tables[0].Rows[0]["StateId"].ToString();
                    cityTxt.Text = ds.Tables[0].Rows[0]["CityName"].ToString();
                    statusDrop.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    StateDropFill();

                }

                SubmitBtn.Text = "Update";

                con.Close();

            }

        }
    }
    protected void SubmitBtn_Click(object sender, EventArgs e)
    {
        mycon();


        if (Request.QueryString["CityId"] == null)
        {

            //already Exist 

            cmd = new SqlCommand("Select * from CityTBl where CityName=@Cnm  ", con);
            cmd.Parameters.AddWithValue("@Cnm", cityTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CityName"].ToString() == cityTxt.Text)
                {

                    Response.Write("<script>alert('City name allready exist')</script>");

                }
            }
            else
            {

                cmd = new SqlCommand("Insert into CityTBl values(@couNM,@staNM,@CityNM,@Sts,@entryD) ", con);
                cmd.Parameters.AddWithValue("@couNM", Dropcoutry.Text);
                cmd.Parameters.AddWithValue("@staNM", txtstate.Text);
                cmd.Parameters.AddWithValue("@CityNM", cityTxt.Text);
                cmd.Parameters.AddWithValue("@Sts", statusDrop.Text);
                cmd.Parameters.AddWithValue("@entryD", System.DateTime.Now.ToString());

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('data insert')</script>");
            }

           
        }

       else if (Request.QueryString["CityId"] != null)
        {

            cmd = new SqlCommand("Select * from CityTBl where CityName=@Cnm and CityId != @Cid", con);
            cmd.Parameters.AddWithValue("@Cid", Request.QueryString["CityId"].ToString());
            cmd.Parameters.AddWithValue("@Cnm", cityTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CityId"].ToString() == cityTxt.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
else
    {

	
            cmd = new SqlCommand("Update CityTBl set CountryId=@CouId,StateId=@staId,CityName=@CitName,Status=@sts where CityId=@Cid ", con);
            cmd.Parameters.AddWithValue("@CouId", Dropcoutry.Text);
            cmd.Parameters.AddWithValue("@staId", txtstate.Text);
            cmd.Parameters.AddWithValue("@CitName", cityTxt.Text);
            cmd.Parameters.AddWithValue("@sts", statusDrop.Text);
            cmd.Parameters.AddWithValue("@Cid", Request.QueryString["CityId"]);

            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('data update')</script>");
        
    }
        }
        con.Close();
        Dropcoutry.SelectedIndex = 0;
        txtstate.SelectedIndex = 0;
        cityTxt.Text = "";
        statusDrop.SelectedIndex = 0;
    }
    protected void Dropcoutry_SelectedIndexChanged(object sender, EventArgs e)
    {
        StateDropFill();
    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        Dropcoutry.SelectedIndex = 0;
        txtstate.SelectedIndex = 0;
        cityTxt.Text = "";
        statusDrop.SelectedIndex = 0;
    }
}