using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_CountryFrom : System.Web.UI.Page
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
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            if (Request.QueryString["CountryId"] != null)
            {
                mycon();

                cmd = new SqlCommand("Select * from CountryTbl where CountryId=@conId ", con);
                cmd.Parameters.AddWithValue("@conId", Request.QueryString["CountryId"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {

                    countryTxt.Text = ds.Tables[0].Rows[0]["CountryName"].ToString();
                    DropStatus.Text = ds.Tables[0].Rows[0]["Status"].ToString();

                }

                submitBtn.Text = "Update";

                con.Close();
            }
        }
     


    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        mycon();

        if (Request.QueryString["CountryId"] == null)
        {

            //already Exist 

            cmd = new SqlCommand("Select * from CountryTbl where CountryName=@Cnm  ", con);
            cmd.Parameters.AddWithValue("@Cnm", countryTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CountryName"].ToString() == countryTxt.Text)
                {

                    Response.Write("<script>alert('Country name allready exist')</script>");

                }
            }

            else
            {
                cmd = new SqlCommand("Insert into CountryTbl values(@CouName,@Status,@date)", con);
                cmd.Parameters.AddWithValue("@CouName", countryTxt.Text);
                cmd.Parameters.AddWithValue("@Status", DropStatus.Text);
                cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('data insert')</script>");

                countryTxt.Text = "";
                DropStatus.SelectedIndex = 0;
            }
        }

      else if (Request.QueryString["CountryId"] != null)
        {

            cmd = new SqlCommand("Select * from CountryTbl where CountryName=@Cnm and CountryId != @Cid", con);
            cmd.Parameters.AddWithValue("@Cid", Request.QueryString["CountryId"].ToString());
            cmd.Parameters.AddWithValue("@Cnm", countryTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CountryName"].ToString() == countryTxt.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
          else
	{

	
            cmd = new SqlCommand("Update CountryTbl set CountryName=@CouName,Status=@Status where CountryId=@cotid", con);
            cmd.Parameters.AddWithValue("@cotid", Request.QueryString["CountryId"]);
            cmd.Parameters.AddWithValue("@CouName", countryTxt.Text);
            cmd.Parameters.AddWithValue("@Status", DropStatus.Text);
           

            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('data Update sucssefully')</script>");

            countryTxt.Text = "";
            DropStatus.SelectedIndex = 0;
    }
        }
        con.Close();
       

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        countryTxt.Text = "";
        DropStatus.SelectedIndex = 0;
    }
}