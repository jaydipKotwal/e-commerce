using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_SubcategoryType : System.Web.UI.Page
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

   

    void subCategoryDropdoen()
    {
        mycon();
        cmd = new SqlCommand("Select * from CategoryTBL", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        subcategoryDroplist.DataSource = ds;
        subcategoryDroplist.DataTextField = "CategoryName";
        subcategoryDroplist.DataValueField = "CategoryId";
        subcategoryDroplist.DataBind();
        con.Close();
        subcategoryDroplist.Items.Insert(0, "--------Select Value-------");
        subcategoryDroplist.Items[0].Value = "";
    }
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            subCategoryDropdoen();

            if (Request.QueryString["sub-catId"] != null)
            {


                mycon();

                cmd = new SqlCommand("Select * from subcategoryTBL where SubcatId=@subId", con);
                cmd.Parameters.AddWithValue("@subId", Request.QueryString["sub-catId"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    Panel1.Visible = true;
                    subcategoryDroplist.Text = ds.Tables[0].Rows[0]["CategoryId"].ToString();
                    SubcategoryTxt.Text = ds.Tables[0].Rows[0]["SubcatName"].ToString();
                    stasusTxt.Text = ds.Tables[0].Rows[0]["SubStatus"].ToString();
                    Image1.ImageUrl = ds.Tables[0].Rows[0]["SubImg"].ToString();

                }

                con.Close();


                subcatBtn.Text = "Update";
            }
        }

  
    }


    protected void subcatBtn_Click(object sender, EventArgs e)
    {
        string path = "";
        //insert--------------------------------------
        mycon();
        if (Request.QueryString["sub-catId"]==null)
        {
            cmd = new SqlCommand("Select * from subcategoryTBL where SubcatName=@Snm  ", con);
            cmd.Parameters.AddWithValue("@Snm", SubcategoryTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["SubcatName"].ToString() == SubcategoryTxt.Text)
                {

                    Response.Write("<script>alert('Sub-Category name allready exist')</script>");

                }
            }

            else{
            

            cmd = new SqlCommand("Insert into subcategoryTBL values(@cname,@sname,@sstatus,@sentdate,@subIg)", con);
            cmd.Parameters.AddWithValue("@cname", subcategoryDroplist.Text);
            cmd.Parameters.AddWithValue("@sname", SubcategoryTxt.Text);
            cmd.Parameters.AddWithValue("@sstatus", stasusTxt.Text);
            cmd.Parameters.AddWithValue("@sentdate", System.DateTime.Now.ToString());
            if (Subcate_img.HasFile)
            {
                Subcate_img.SaveAs(Server.MapPath("~/img/" + Subcate_img.FileName));
                path = "~/img/" + Subcate_img.FileName;
            }
            cmd.Parameters.AddWithValue("@subIg", path);

            cmd.ExecuteNonQuery();

         
            Response.Write("<script>alert('data insert')</script>");
            }
        }

       //update--------------------------

        else if (Request.QueryString["sub-catId"] != null)
        {

            cmd = new SqlCommand("Update subcategoryTBL set CategoryId=@Catname,SubcatName=@subname,SubStatus=@substatus,SubImg=@subIg where SubcatId=@subId ", con);
            cmd.Parameters.AddWithValue("Catname", subcategoryDroplist.Text);
            cmd.Parameters.AddWithValue("@subname", SubcategoryTxt.Text);
            cmd.Parameters.AddWithValue("@substatus", stasusTxt.Text);
            cmd.Parameters.AddWithValue("@subId", Request.QueryString["sub-catId"]);
            if (Subcate_img.HasFile)
            {
                Subcate_img.SaveAs(Server.MapPath("~/img/" + Subcate_img.FileName));
                path = "~/img/" + Subcate_img.FileName;
            }
            else
            {
                path = Image1.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@subIg", path);

            cmd.ExecuteNonQuery();
          


            //Response.Redirect("Subcategory.aspx");
            Response.Write("<script>alert('Update sucsussfuly')</script>");

        }

        con.Close();
        subcategoryDroplist.Text = "";
        SubcategoryTxt.Text = "";
        stasusTxt.SelectedIndex = 0;

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        subcategoryDroplist.Text = "";
        SubcategoryTxt.Text = "";
        stasusTxt.SelectedIndex = 0;
    }
}