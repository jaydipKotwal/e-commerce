using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_ThirdcategoryType : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con=new SqlConnection (@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

    void subCategoryFill()
    {
        mycon();

        cmd = new SqlCommand("Select * from subcategoryTBL where CategoryId =@catId", con);
        cmd.Parameters.AddWithValue("@catId", catgoryDropdown.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        subcatDropdown.DataSource = ds;
        subcatDropdown.DataTextField = "SubcatName";
        subcatDropdown.DataValueField = "SubcatId";
        subcatDropdown.DataBind();
        con.Close();
        subcatDropdown.Items.Insert(0, "-------Select Sub-category------");
        subcatDropdown.Items[0].Value = "";
    }

    void ThirdcategoryDopdown()
    {
        mycon();

        cmd = new SqlCommand("Select * from CategoryTBL", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        catgoryDropdown.DataSource = ds;
        catgoryDropdown.DataTextField = "CategoryName";
        catgoryDropdown.DataValueField = "CategoryId";
        catgoryDropdown.DataBind();
        con.Close();
        catgoryDropdown.Items.Insert(0, "------Select value-------");
        catgoryDropdown.Items[0].Value = "";
    }

   

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            ThirdcategoryDopdown();

            if (Request.QueryString["Third-catId"] != null)
            {

                mycon();

                cmd = new SqlCommand("Select * from ThirdCatTbl where ThirdcatId=@ThirdCatId", con);
                cmd.Parameters.AddWithValue("@ThirdCatId", Request.QueryString["Third-catId"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    Panel1.Visible = true;
                    catgoryDropdown.Text = ds.Tables[0].Rows[0]["CategoryId"].ToString();
                    string SubcatId = ds.Tables[0].Rows[0]["SubcategoryId"].ToString();
                    subcatDropdown.Text = SubcatId;
                    thirdCategory.Text = ds.Tables[0].Rows[0]["ThirdCatName"].ToString();
                    DropStatus.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    Image1.ImageUrl = ds.Tables[0].Rows[0]["ThirdImg"].ToString();

                    subCategoryFill();


                }
                submitbtn.Text = "Update";

                con.Close();
            }
        }

    

    }
    protected void submitbtn_Click(object sender, EventArgs e)
    {
        string path = "";
        mycon();
        if (Request.QueryString["Third-catId"] == null)
        {
            //already Exist 

            cmd = new SqlCommand("Select * from ThirdCatTbl where ThirdCatName=@Tnm  ", con);
            cmd.Parameters.AddWithValue("@Tnm", thirdCategory.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["ThirdCatName"].ToString() == thirdCategory.Text)
                {

                    Response.Write("<script>alert('Third-Category name allready exist')</script>");

                }
            }

            else
            {


                cmd = new SqlCommand("Insert into ThirdCatTbl values (@cat,@sucat,@thirdcat,@thirdImg,@status,@endate)", con);
                cmd.Parameters.AddWithValue("@cat", catgoryDropdown.Text);
                cmd.Parameters.AddWithValue("@sucat", subcatDropdown.Text);
                cmd.Parameters.AddWithValue("@thirdcat", thirdCategory.Text);
                if (ThirdImg.HasFile)
                {
                    ThirdImg.SaveAs(Server.MapPath("~/img/" + ThirdImg.FileName));
                    path = "~/img/" + ThirdImg.FileName;
                }
                cmd.Parameters.AddWithValue("@thirdImg", path);
                cmd.Parameters.AddWithValue("@status", DropStatus.Text);
                cmd.Parameters.AddWithValue("@endate", System.DateTime.Now.ToString());

                cmd.ExecuteNonQuery();


                Response.Write("<script>alert('data Insert')</script>");

            }
        }

        else if (Request.QueryString["Third-catId"] != null)
        {

            cmd = new SqlCommand("Update ThirdCatTbl set CategoryId=@CatId,SubcategoryId=@subId,ThirdCatName=@ThirdcatName,ThirdImg=@thirdImg,Status=@stat where ThirdcatId=@thirdId", con);

            cmd.Parameters.AddWithValue("@CatId", catgoryDropdown.Text);
            cmd.Parameters.AddWithValue("@subId", subcatDropdown.Text);
            cmd.Parameters.AddWithValue("@ThirdcatName", thirdCategory.Text);
            if (ThirdImg.HasFile)
            {
                ThirdImg.SaveAs(Server.MapPath("~/img/" + ThirdImg.FileName));
                path = "~/img/" + ThirdImg.FileName;
            }
            else
            {
                path = Image1.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@thirdImg", path);
            cmd.Parameters.AddWithValue("@stat", DropStatus.Text);
            cmd.Parameters.AddWithValue("@thirdId", Request.QueryString["Third-catId"]);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Update data sucssufully')</script>");

        }
        con.Close();

      

    }
    protected void catgoryDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {

        subCategoryFill();

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        catgoryDropdown.SelectedIndex = 0;
        subcatDropdown.SelectedIndex = 0;
        thirdCategory.Text = "";
        DropStatus.SelectedIndex = 0;
    }
}