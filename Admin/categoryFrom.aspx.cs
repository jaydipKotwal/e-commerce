using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_categoryFrom : System.Web.UI.Page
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

            if (Request.QueryString["cid"] != null)
            {
              
                mycon();
                cmd = new SqlCommand("Select * from CategoryTBL where CategoryId=@catId", con);
                cmd.Parameters.AddWithValue("@catId", Request.QueryString["cid"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                   
                    Panel1.Visible = true;
                    category_Input.Text = ds.Tables[0].Rows[0]["CategoryName"].ToString();
                    category_dropdowwn.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    Image1.ImageUrl = ds.Tables[0].Rows[0]["Icon"].ToString();

                    submitBtn.Text = "Update";

                }

                con.Close();

            }
        }
    }

    protected void Category_Add(object sender, EventArgs e)
    {
        mycon();
        string path = "";


        //.insert
        if (Request.QueryString["cid"] == null)
        {

         
            cmd = new SqlCommand("Select * from CategoryTBL where CategoryName=@cnm  ", con);
            cmd.Parameters.AddWithValue("@cnm", category_Input.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CategoryName"].ToString() == category_Input.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
             
            else
            {

                cmd = new SqlCommand("Insert into CategoryTBL values(@cname,@cimg,@cstatus,@entryD) ", con);
                cmd.Parameters.AddWithValue("@cname", category_Input.Text);

                if (category_img.HasFile)
                {
                    category_img.SaveAs(Server.MapPath("~/img/" + category_img.FileName));
                    path = "~/img/" + category_img.FileName;
                }
                cmd.Parameters.AddWithValue("@cimg", path);
                cmd.Parameters.AddWithValue("@cstatus", category_dropdowwn.Text);
                cmd.Parameters.AddWithValue("@entryD", System.DateTime.Now.ToString());

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('data insert')</script>");
            }


        }


        //udpade query -----------------------------------------------------------------------------------------

        else if (Request.QueryString["cid"] != null)
        {
            cmd = new SqlCommand("Select * from CategoryTBL where CategoryName=@cnm and CategoryId != @catid", con);
            cmd.Parameters.AddWithValue("@catid", Request.QueryString["cid"].ToString());
            cmd.Parameters.AddWithValue("@cnm", category_Input.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["CategoryName"].ToString() == category_Input.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
            else
            {

            

        cmd = new SqlCommand("Update CategoryTBL set CategoryName=@cupname,Icon=@cimg,Status=@cstatus,EntryDate=@entryD where CategoryId=@Cid ", con);
        cmd.Parameters.AddWithValue("@cupname", category_Input.Text);
        if (category_img.HasFile)
        {
            category_img.SaveAs(Server.MapPath("~/img/" + category_img.FileName));
            path = "~/img/" + category_img.FileName;
        }
        else
        {
            path = Image1.ImageUrl;
        }
        cmd.Parameters.AddWithValue("@cimg", path);
        cmd.Parameters.AddWithValue("cstatus", category_dropdowwn.Text);
        cmd.Parameters.AddWithValue("@entryD", System.DateTime.Now.ToString());
        cmd.Parameters.AddWithValue("@Cid", Request.QueryString["cid"]);

        cmd.ExecuteNonQuery();

        Response.Write("<script>alert('data update')</script>");
            }
	}
          
        



        category_Input.Text = "";
        //category_dropdowwn.SelectedIndex = 0;
        Image1.ImageUrl = "";
        con.Close();
    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        category_Input.Text = "";
        category_dropdowwn.SelectedIndex = 0;
        Image1.ImageUrl = "";
    }
}