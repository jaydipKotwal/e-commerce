using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_SpecificationForm : System.Web.UI.Page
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
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            if (Request.QueryString["SpecificationTypeId"] != null)
            {

                mycon();

                cmd = new SqlCommand("select * from SpecificationTypeTBL where SpecificationID=@Sid", con);
                cmd.Parameters.AddWithValue("@Sid", Request.QueryString["SpecificationTypeId"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    SpecificationTxt.Text = ds.Tables[0].Rows[0]["SpecifiName"].ToString();
                    SpecificationDropdown.Text = ds.Tables[0].Rows[0]["SpecifiType"].ToString();
                    StatusDrop.Text = ds.Tables[0].Rows[0]["SpecifiStatus"].ToString();
                   

                }

                submitBtn.Text = "Update";

                con.Close();

            }

        }
    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        mycon();
        if (Request.QueryString["SpecificationTypeId"] == null)
        {
            
                cmd = new SqlCommand("Insert into SpecificationTypeTBL values(@SpeciTx,@SpeDrop,@Sts) ", con);
                cmd.Parameters.AddWithValue("@SpeciTx", SpecificationTxt.Text);
                cmd.Parameters.AddWithValue("@SpeDrop", SpecificationDropdown.Text);
                cmd.Parameters.AddWithValue("@Sts", StatusDrop.Text);

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('data insert')</script>");
            

           
        }

        else if (Request.QueryString["SpecificationTypeId"] != null)
        {
            cmd = new SqlCommand("Select * from SpecificationTypeTBL where SpecifiName=@snm and SpecificationID != @sid", con);
            cmd.Parameters.AddWithValue("@sid", Request.QueryString["SpecificationTypeId"].ToString());
            cmd.Parameters.AddWithValue("@snm", SpecificationTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["SpecifiName"].ToString() == SpecificationTxt.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
            else{

              

            cmd = new SqlCommand("Update SpecificationTypeTBL set SpecifiName=@SpeciTx,SpecifiType=@SpeDrop,SpecifiStatus=@Sts where SpecificationID=@Sid", con);
            cmd.Parameters.AddWithValue("@SpeciTx", SpecificationTxt.Text);
            cmd.Parameters.AddWithValue("@SpeDrop", SpecificationDropdown.Text);
            cmd.Parameters.AddWithValue("@Sts", StatusDrop.Text);


            cmd.Parameters.AddWithValue("@Sid", Request.QueryString["SpecificationTypeId"]);
            cmd.ExecuteNonQuery();


            Response.Write("<script>alert('Update sucsussfuly')</script>");
            }
        }
        con.Close();
     
    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        SpecificationDropdown.SelectedIndex = 0;
        SpecificationTxt.Text = "";
        StatusDrop.SelectedIndex = 0;
    }
}