using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_BrandFrom : System.Web.UI.Page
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
            if (Request.QueryString["BrandId"] != null)
            {
                mycon();

                cmd = new SqlCommand("select * from BrandTbl where BrandId=@brId", con);
                cmd.Parameters.AddWithValue("@brId", Request.QueryString["BrandId"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count >0 )
                {
                    BrandTxt.Text = ds.Tables[0].Rows[0]["BrandName"].ToString();
                    stausDrop.Text = ds.Tables[0].Rows[0]["BrandStatus"].ToString();
                }

                submitBtn.Text = "Update";

                con.Close();
            }
        }
    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        mycon();
        if (Request.QueryString["BrandId"] == null)
        {
            //already Exist 

            cmd = new SqlCommand("Select * from BrandTbl where BrandName=@Bnm  ", con);
            cmd.Parameters.AddWithValue("@Bnm", BrandTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["BrandName"].ToString() == BrandTxt.Text)
                {

                    Response.Write("<script>alert('Brand name allready exist')</script>");

                }
            }

            else{

            
            cmd = new SqlCommand("Insert into BrandTbl values(@BrandName,@sts,@EdateTime)", con);
            cmd.Parameters.AddWithValue("@BrandName", BrandTxt.Text);
            cmd.Parameters.AddWithValue("@sts", stausDrop.Text);
            cmd.Parameters.AddWithValue("@EdateTime", System.DateTime.Now.ToString());
            cmd.ExecuteNonQuery();
            BrandTxt.Text = "";
            stausDrop.Text = "";
            Response.Write("<script>alert('data insert')</script>");
            }
        }

        else if (Request.QueryString["BrandId"] != null)
        {

            cmd = new SqlCommand("Select * from BrandTbl where BrandName=@Bnm and BrandId != @Bid", con);
            cmd.Parameters.AddWithValue("@Bid", Request.QueryString["BrandId"].ToString());
            cmd.Parameters.AddWithValue("@Bnm", BrandTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["BrandName"].ToString() == BrandTxt.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }

            else
	{

	
            cmd = new SqlCommand("Update BrandTbl set BrandName=@brName,BrandStatus=@brStatus where BrandId=@brId", con);
            cmd.Parameters.AddWithValue("@brName", BrandTxt.Text);
            cmd.Parameters.AddWithValue("@brStatus", stausDrop.Text);
            cmd.Parameters.AddWithValue("@brId", Request.QueryString["BrandId"]);
            cmd.ExecuteNonQuery();

           
            BrandTxt.Text = "";
            stausDrop.SelectedIndex = 0;
            Response.Write("<script>alert('Update sucsussfuly')</script>");
    }
        }
        con.Close();

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        BrandTxt.Text = "";
        stausDrop.SelectedIndex = 0;
    }
}