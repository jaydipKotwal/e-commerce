using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_product : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataTable dt;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }
  


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

        }
       
        mycon();


        if (Request.QueryString["proName"] != null)
        {
            cmd = new SqlCommand("select * from ProductTBL where ProductName=@prod ", con);
            cmd.Parameters.AddWithValue("@prod", Request.QueryString["proName"]);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            ProductList.DataSource = dt;
            ProductList.DataBind();

        }
 

      else if (Request.QueryString["subid"] != null)
        {
            //productlist



            if (Request.QueryString["thircatid"] != null)
            {

                if (priceFillter.SelectedValue == "2")
                {
                    cmd = new SqlCommand("select * from ProductTBL where ThirdCategoryId=@tid order by ProductPrice", con);
                    cmd.Parameters.AddWithValue("@tid", Request.QueryString["thircatid"]);

                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();

                }
                else if (priceFillter.SelectedValue == "3")
                {
                    cmd = new SqlCommand("select * from ProductTBL where ThirdCategoryId=@tid order by ProductPrice DESC", con);
                    cmd.Parameters.AddWithValue("@tid", Request.QueryString["thircatid"]);

                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();

                }
                else
                {
                    cmd = new SqlCommand("select * from ProductTBL where ThirdCategoryId=@tid ", con);
                    cmd.Parameters.AddWithValue("@tid", Request.QueryString["thircatid"]);
                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();

                }


                //brandlist
                cmd = new SqlCommand("select distinct br.BrandId, br.BrandName from ProductTBL as pro join BrandTbl as br on pro.BrandId = br.BrandId where ThirdCategoryId=@tid", con);
                cmd.Parameters.AddWithValue("@tid", Request.QueryString["thircatid"]);
                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                BrandList.DataSource = dt;
                BrandList.DataBind();

            }

            else
            {

                //filtter start here
                if (priceFillter.SelectedValue == "2")
                {
                    cmd = new SqlCommand("select * from ProductTBL where SubcategoryId=@sid order by ProductPrice", con);
                    cmd.Parameters.AddWithValue("@sid", Request.QueryString["subid"]);

                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();

                }
                else if (priceFillter.SelectedValue == "3")
                {
                    cmd = new SqlCommand("select * from ProductTBL where SubcategoryId=@sid order by ProductPrice DESC", con);
                    cmd.Parameters.AddWithValue("@sid", Request.QueryString["subid"]);

                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();

                }

                else
                {
                    cmd = new SqlCommand("select * from ProductTBL where SubcategoryId=@sid ", con);
                    cmd.Parameters.AddWithValue("@sid", Request.QueryString["subid"]);
                    da = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    da.Fill(dt);
                    ProductList.DataSource = dt;
                    ProductList.DataBind();
                }


                //brandlist
                cmd = new SqlCommand("select distinct br.BrandId, br.BrandName from ProductTBL as pro join BrandTbl as br on pro.BrandId = br.BrandId where SubcategoryId=@sid", con);
                cmd.Parameters.AddWithValue("@sid", Request.QueryString["subid"]);
                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                BrandList.DataSource = dt;
                BrandList.DataBind();
            }





            //subcatlist
            cmd = new SqlCommand("select * from subcategoryTBL where CategoryId=@cid ", con);
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            SubcatList.DataSource = dt;
            SubcatList.DataBind();



            //thirdcatlist

            cmd = new SqlCommand("select * from ThirdCatTbl where SubcategoryId=@sid ", con);
            cmd.Parameters.AddWithValue("@sid", Request.QueryString["subid"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            thirdcatList.DataSource = dt;
            thirdcatList.DataBind();





        }



        else if (Request.QueryString["catid"] != null)
        {

            if (priceFillter.SelectedValue == "2")
            {
                cmd = new SqlCommand("select * from ProductTBL where CategoryId=@cid order by ProductPrice", con);
                cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);

                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                ProductList.DataSource = dt;
                ProductList.DataBind();

            }
            else if (priceFillter.SelectedValue == "3")
            {
                cmd = new SqlCommand("select * from ProductTBL where CategoryId=@cid order by ProductPrice DESC", con);
                cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);

                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                ProductList.DataSource = dt;
                ProductList.DataBind();

            }

            else
            {
                cmd = new SqlCommand("select * from ProductTBL where CategoryId=@cid ", con);
                cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);
                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                ProductList.DataSource = dt;
                ProductList.DataBind();
            }




            cmd = new SqlCommand("select * from subcategoryTBL where CategoryId=@cid ", con);
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            SubcatList.DataSource = dt;
            SubcatList.DataBind();

            cmd = new SqlCommand("select distinct br.BrandId, br.BrandName from ProductTBL as pro join BrandTbl as br on pro.BrandId = br.BrandId where CategoryId=@cid", con);
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            BrandList.DataSource = dt;
            BrandList.DataBind();

            cmd = new SqlCommand("select * from ThirdCatTbl where CategoryId=@cid ", con);
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["catid"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            thirdcatList.DataSource = dt;
            thirdcatList.DataBind();





        }
        else
        {
            cmd = new SqlCommand("select * from ProductTBL", con);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            ProductList.DataSource = dt;
            ProductList.DataBind();

           



            //cmd = new SqlCommand("select * from subcategoryTBL  ", con);
            //da = new SqlDataAdapter(cmd);
            //dt = new DataTable();
            //da.Fill(dt);
            //SubcatList.DataSource = dt;
            //SubcatList.DataBind();

        }

        con.Close();

    }
    protected void SubcatList_ItemCommand(object source, DataListCommandEventArgs e)
    {


    }


  
    protected void pricefillterBtn_Click(object sender, EventArgs e)
    {
        mycon();
        int minPri = Convert.ToInt32(Request.Form["minRangeprice"]);
        int maxPri = Convert.ToInt32(Request.Form["maxRangeprice"]);
        if (Request.QueryString["thircatid"] != null)
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM ProductTBL WHERE ThirdCategoryId=@trd AND ProductPrice BETWEEN @min AND @max", con);
            cmd.Parameters.AddWithValue("@trd", Request.QueryString["thircatid"]);

            cmd.Parameters.AddWithValue("@min", minPri);
            cmd.Parameters.AddWithValue("@max", maxPri);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);

            ProductList.DataSource = dt;
            ProductList.DataBind();
        }
      else if (Request.QueryString["subid"] != null)
        {

            SqlCommand cmd = new SqlCommand("SELECT * FROM ProductTBL WHERE SubcategoryId=@sub AND ProductPrice BETWEEN @min AND @max", con);
            cmd.Parameters.AddWithValue("@sub", Request.QueryString["subid"]);

            cmd.Parameters.AddWithValue("@min", minPri);
            cmd.Parameters.AddWithValue("@max", maxPri);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);

            ProductList.DataSource = dt;
            ProductList.DataBind();

        }
        else if (Request.QueryString["catid"] != null)
        {

            SqlCommand cmd = new SqlCommand("SELECT * FROM ProductTBL WHERE CategoryId=@cat AND ProductPrice BETWEEN @min AND @max", con);
            cmd.Parameters.AddWithValue("@cat", Request.QueryString["catid"]);

            cmd.Parameters.AddWithValue("@min", minPri);
            cmd.Parameters.AddWithValue("@max", maxPri);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);

            ProductList.DataSource = dt;
            ProductList.DataBind();

        }
       
        else
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM ProductTBL WHERE ProductPrice BETWEEN @min AND @max", con);
            cmd.Parameters.AddWithValue("@min", minPri);
            cmd.Parameters.AddWithValue("@max", maxPri);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);

            ProductList.DataSource = dt;
            ProductList.DataBind();
        }
      
        con.Close();


    }
   
}