using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class Admin_StateForm : System.Web.UI.Page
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

    void countryDropdownFill()
    {
        mycon();

        cmd = new SqlCommand("Select * from CountryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        CountryDropdownList.DataSource = ds;
        CountryDropdownList.DataTextField = "CountryName";
        CountryDropdownList.DataValueField = "CountryId";
        CountryDropdownList.DataBind();
        con.Close();
        CountryDropdownList.Items.Insert(0, "-------Select Sub-category------");
        CountryDropdownList.Items[0].Value = "";


        con.Close();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            countryDropdownFill();

            if (Request.QueryString["StateId"] != null)
            {
                mycon();

                cmd = new SqlCommand("Select * from StateTbl where StateId=@stId ",con);
                cmd.Parameters.AddWithValue("@stId", Request.QueryString["StateId"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    StatTxt.Text = ds.Tables[0].Rows[0]["StateName"].ToString();
                    CountryDropdownList.Text = ds.Tables[0].Rows[0]["CountryId"].ToString();
                    StatusDrop.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                }

                SubmitBtn.Text = "Update";
                con.Close();
            }

        }
    }

    protected void SubmitBtn_Click(object sender, EventArgs e)
    {

        if (Request.QueryString["StateId"] == null)
        {
            mycon();

            //already Exist 

            cmd = new SqlCommand("Select * from StateTbl where StateName=@Snm  ", con);
            cmd.Parameters.AddWithValue("@Snm", StatTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["StateName"].ToString() == StatTxt.Text)
                {

                    Response.Write("<script>alert('State name allready exist')</script>");

                }
            }
            else{

            
            cmd = new SqlCommand("Insert into StateTbl values(@StatName,@counId,@status,@entdate)", con);
            cmd.Parameters.AddWithValue("@StatName", StatTxt.Text);
            cmd.Parameters.AddWithValue("@counId", CountryDropdownList.Text);
            cmd.Parameters.AddWithValue("@status", StatusDrop.Text);
            cmd.Parameters.AddWithValue("@entdate", System.DateTime.Now.ToString());

            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('data Insert')</script>");
            }
        }

        else if (Request.QueryString["StateId"] != null)
        {

            cmd = new SqlCommand("Update StateTbl set StateName=@sname,CountryId=@couId,Status=@sta where StateId=@stId",con);
            cmd.Parameters.AddWithValue("@sname", StatTxt.Text);
            cmd.Parameters.AddWithValue("@couId", CountryDropdownList.Text);
            cmd.Parameters.AddWithValue("@sta", StatusDrop.Text);
            cmd.Parameters.AddWithValue("@stId", Request.QueryString["StateId"]);

            cmd.ExecuteNonQuery();


            Response.Write("<script>alert('data Update sucsussfully')</script>");

        }
        con.Close();

       

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        StatTxt.Text = "";
        CountryDropdownList.SelectedIndex = 0;
        StatusDrop.SelectedIndex = 0;

    }
}