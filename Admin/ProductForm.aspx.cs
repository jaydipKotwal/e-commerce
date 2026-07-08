using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_ProductForm : System.Web.UI.Page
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

    void FillGrid()
    {
        mycon();
        //cmd = new SqlCommand("select sp.*,stype.SpecifiName from SpecificationProduct as sp join SpecificationTypeTBL as stype on sp.SpecificationType=stype.SpecificationID where ProductID=@pid", con);
        cmd = new SqlCommand("select spro.*,soption.SpecificationValue,stype.SpecifiName from SpecificationProduct as spro left join SpecificationOptionTBL as soption on soption.SpeficationOpId=spro.SpecificationOption join SpecificationTypeTBL as stype on stype.SpecificationID=spro.SpecificationType where ProductID=@pid", con);
        //cmd = new SqlCommand("select spro.*,soption.SpecificationValue from SpecificationProduct as spro left join SpecificationOptionTBL as soption on soption.SpeficationOpId=spro.SpecificationOption where ProductID=@pid", con);
        cmd.Parameters.AddWithValue("@pid", Request.QueryString["ProdId"]);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ProductListGridView.DataSource = ds;
        ProductListGridView.DataBind();
        con.Close();
    }

  

    void FillGridImg()
    {
        mycon();
        cmd = new SqlCommand("select simg.*,sop.SpecificationValue from SpecificationProductImg as simg  join SpecificationOptionTBL as sop on sop.SpeficationOpId=simg.Color where ProductId=@pid ", con);
        cmd.Parameters.AddWithValue("@pid", Request.QueryString["ProdId"]);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ProductImgGridView.DataSource = ds;
        ProductImgGridView.DataBind();
        con.Close();
    }

    void categoryDropdownFill()
    {
        mycon();

        cmd = new SqlCommand("select * from CategoryTBL ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        categoryDropdown.DataSource = ds;
        categoryDropdown.DataTextField = "CategoryName";
        categoryDropdown.DataValueField = "CategoryId";
        categoryDropdown.DataBind();
        con.Close();
        categoryDropdown.Items.Insert(0, "----select value-----");
        categoryDropdown.Items[0].Value = "";
      

        con.Close();
    }

    void SubcategoryDropFill()
    {
        mycon();
        cmd = new SqlCommand("Select * from subcategoryTBL where CategoryId=@catId", con);
        cmd.Parameters.AddWithValue("@catId", categoryDropdown.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        subCategoryDropdown.DataSource = ds;
        subCategoryDropdown.DataTextField = "SubcatName";
        subCategoryDropdown.DataValueField = "SubcatId";
        subCategoryDropdown.DataBind();
        con.Close();
        subCategoryDropdown.Items.Insert(0, "----select value----");
        subCategoryDropdown.Items[0].Value = "";

    }

    void ThirdCategoryDropFill()
    {
        mycon();

        cmd = new SqlCommand("Select * from ThirdCatTbl where SubcategoryId=@subId", con);
        cmd.Parameters.AddWithValue("@subId", subCategoryDropdown.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ThirdCategoryDropdown.DataSource = ds;
        ThirdCategoryDropdown.DataTextField = "ThirdCatName";
        ThirdCategoryDropdown.DataValueField = "ThirdcatId";
        ThirdCategoryDropdown.DataBind();
        con.Close();
        ThirdCategoryDropdown.Items.Insert(0, "-----select value------");
        ThirdCategoryDropdown.Items[0].Value = "";

        con.Close();
    }

    void BrandDropFill()
    {
        mycon();

        cmd = new SqlCommand("select * from BrandTbl ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        BrandDropdown.DataSource = ds;
        BrandDropdown.DataTextField = "BrandName";
        BrandDropdown.DataValueField = "BrandId";
        BrandDropdown.DataBind();
        con.Close();
        BrandDropdown.Items.Insert(0, "-----select Brand-----");
        BrandDropdown.Items[0].Value = "";

        con.Close();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            categoryDropdownFill();
           

            if (Request.QueryString["ProdId"] != null)
            {
                Panel1.Visible = true;
                mycon();

                cmd = new SqlCommand("Select * from ProductTBL where ProductId=@ProId", con);
                cmd.Parameters.AddWithValue("@ProId", Request.QueryString["ProdId"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    categoryDropdown.Text = ds.Tables[0].Rows[0]["CategoryId"].ToString();
                    subCategoryDropdown.Text = ds.Tables[0].Rows[0]["SubcategoryId"].ToString();
                    ThirdCategoryDropdown.Text = ds.Tables[0].Rows[0]["ThirdCategoryId"].ToString();
                    BrandDropdown.Text = ds.Tables[0].Rows[0]["BrandId"].ToString();
                    ProductName.Text = ds.Tables[0].Rows[0]["ProductName"].ToString();
                    Image1.ImageUrl = ds.Tables[0].Rows[0]["ProImg"].ToString();
                    ProductPrice.Text = ds.Tables[0].Rows[0]["ProductPrice"].ToString();
                    discriptionTxt.Text = ds.Tables[0].Rows[0]["Discription"].ToString();
                    DropStatus.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    SubcategoryDropFill();
                    ThirdCategoryDropFill();
                    BrandDropFill();
                

                }
                SubmitBtn.Text = "Update";
                con.Close();

                FillGrid();

                FillGridImg();
                //Add spacification BTN Visible 
                AddSpeccificationBtn.Visible = true;
                AdImgBtn.Visible = true;
              
            }
           
        }
    }
    protected void categoryDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {
        SubcategoryDropFill();
    }
    protected void subCategoryDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {
        ThirdCategoryDropFill();
    }
    protected void ThirdCategoryDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {
        BrandDropFill();
    }
    protected void SubmitBtn_Click(object sender, EventArgs e)
    {
        string path = "";
        mycon();
        if (Request.QueryString["ProdId"] == null)
        {

            //already Exist 

            cmd = new SqlCommand("Select * from ProductTBL where ProductName=@Pnm  ", con);
            cmd.Parameters.AddWithValue("@Pnm", ProductName.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["ProductName"].ToString() == ProductName.Text)
                {

                    Response.Write("<script>alert('Product name allready exist')</script>");

                }
            }

            else{
          

            cmd = new SqlCommand("Insert into ProductTBL values(@catId,@subId,@thirdCatId,@Bradnm,@Producnm,@proimg,@ProductPri,@discrip,@stat,@entrydate)", con);
            cmd.Parameters.AddWithValue("@catId", categoryDropdown.Text);
            cmd.Parameters.AddWithValue("@subId", subCategoryDropdown.Text);
            cmd.Parameters.AddWithValue("@thirdCatId", ThirdCategoryDropdown.Text);
            cmd.Parameters.AddWithValue("@Bradnm", BrandDropdown.Text);
            cmd.Parameters.AddWithValue("@Producnm", ProductName.Text);
            if (proImg.HasFile)
            {
                proImg.SaveAs(Server.MapPath("~/img/" + proImg.FileName));
                path = "~/img/" + proImg.FileName;
            }
            cmd.Parameters.AddWithValue("@proimg", path);

            cmd.Parameters.AddWithValue("@ProductPri", ProductPrice.Text);
           
            cmd.Parameters.AddWithValue("@discrip", discriptionTxt.Text);
            cmd.Parameters.AddWithValue("@stat", DropStatus.Text);
            cmd.Parameters.AddWithValue("@entrydate", System.DateTime.Now.ToString());

            cmd.ExecuteNonQuery();


            Response.Write("<script>alert('data insert')</script>");

            //categoryDropdown.SelectedIndex = 0;
            //subCategoryDropdown.SelectedIndex = 0;
            //ThirdCategoryDropdown.SelectedIndex = 0;
            //BrandDropdown.SelectedIndex = 0;
            ProductName.Text = "";
            ProductPrice.Text = "";
            discriptionTxt.Text = "";
            //DropStatus.SelectedIndex = 0;
            }
        }

        else if (Request.QueryString["ProdId"] != null)
        {
            cmd = new SqlCommand("Select * from ProductTBL where ProductName=@pnm and ProductId != @pid", con);
            cmd.Parameters.AddWithValue("@pid", Request.QueryString["ProdId"].ToString());
            cmd.Parameters.AddWithValue("@pnm", ProductName.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["ProductName"].ToString() == ProductName.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }
            else
	{


        cmd = new SqlCommand("Update ProductTBL set CategoryId=@catId,SubcategoryId=@subId,ThirdCategoryId=@thirdId,BrandId=@BrName,ProductName=@Proname,ProImg=@proim,ProductPrice=@Price,Discription=@discri,Status=@sts where ProductId=@PrId", con);
            cmd.Parameters.AddWithValue("@catId", categoryDropdown.Text);
            cmd.Parameters.AddWithValue("@subId", subCategoryDropdown.Text);
            cmd.Parameters.AddWithValue("@thirdId", ThirdCategoryDropdown.Text);
            cmd.Parameters.AddWithValue("@BrName", BrandDropdown.Text);
            cmd.Parameters.AddWithValue("@Proname", ProductName.Text);
            if (proImg.HasFile)
            {
                proImg.SaveAs(Server.MapPath("~/img/" + proImg.FileName));
                path = "~/img/" + proImg.FileName;
            }
            else
            {
                path = Image1.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@proim", path);
            cmd.Parameters.AddWithValue("@Price", ProductPrice.Text);
            cmd.Parameters.AddWithValue("@discri", discriptionTxt.Text);
            cmd.Parameters.AddWithValue("@sts", DropStatus.Text);
            cmd.Parameters.AddWithValue("@PrId", Request.QueryString["ProdId"]);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Update data sucssufully')</script>");
    }

        }
        con.Close();

       
    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        categoryDropdown.SelectedIndex = 0;
        subCategoryDropdown.SelectedIndex = 0;
        ThirdCategoryDropdown.SelectedIndex = 0;
        BrandDropdown.SelectedIndex = 0;
        ProductName.Text = "";
        ProductPrice.Text = "";
        discriptionTxt.Text = "";
        DropStatus.SelectedIndex = 0;
    }
    protected void ProductListGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteBtn")
        {
            mycon();
            string id = e.CommandArgument.ToString();
            cmd = new SqlCommand("Delete from SpecificationProduct where SpecificationProductId=@Sid", con);
            cmd.Parameters.AddWithValue("@Sid", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGrid();

            
        }
    }
    protected void ProductImgGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "del")
        {
            mycon();
            string id = e.CommandArgument.ToString();
            cmd = new SqlCommand("Delete from SpecificationProductImg where SpecificationImgId=@Sid", con);
            cmd.Parameters.AddWithValue("@Sid", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGridImg();


        }
    }
}