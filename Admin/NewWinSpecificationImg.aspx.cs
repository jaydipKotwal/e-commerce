using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_NewWinSpecificationImg : System.Web.UI.Page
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

    void ColorDropdownList()
    {
        mycon();
        cmd = new SqlCommand("Select * from SpecificationOptionTBL where SpacificationOption='1' ", con);
        da=new SqlDataAdapter (cmd);
        ds=new DataSet ();
        da.Fill(ds);
        ColorDropdown.DataSource = ds;
        ColorDropdown.DataTextField = "SpecificationValue";
        ColorDropdown.DataValueField = "SpeficationOpId";
        ColorDropdown.DataBind();
        con.Close();
        ColorDropdown.Items.Insert(0, "----select value-----");
        ColorDropdown.Items[0].Value = "";
        con.Close();

    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ColorDropdownList();
            if (Request.QueryString["Edit"] != null)
            {
                mycon();

                cmd = new SqlCommand("Select * from SpecificationProductImg where SpecificationImgId=@simgId", con);
                cmd.Parameters.AddWithValue("@simgId", Request.QueryString["Edit"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count>0)
                {
                    StatusDrop.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    ColorDropdown.Text = ds.Tables[0].Rows[0]["Color"].ToString();
                    ProductImg.ImageUrl = ds.Tables[0].Rows[0]["SpecifiImg"].ToString();


                }

                con.Close();
            }
        }

    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["Edit"] == null)
        {
            mycon();
            string path = "";

            cmd = new SqlCommand("Insert into SpecificationProductImg values(@Pid,@Simg,@Col,@sts)", con);
            cmd.Parameters.AddWithValue("@Pid", Request.QueryString["ProdId"]);
            if (ProductImgUpload.HasFile)
            {
                ProductImgUpload.SaveAs(Server.MapPath("~/img/" + ProductImgUpload.FileName));
                path = "~/img/" + ProductImgUpload.FileName;
            }
            cmd.Parameters.AddWithValue("@Simg", path);
            cmd.Parameters.AddWithValue("@Col", ColorDropdown.Text);
            cmd.Parameters.AddWithValue("@sts", StatusDrop.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            Response.Write("<script>window.opener.location.reload(); window.close();</script>");

        }

        else if (Request.QueryString["Edit"] != null)
        {
            string path = "";
            mycon();

            cmd = new SqlCommand("Update SpecificationProductImg set Color=@col,Status=@sts,SpecifiImg=@img where SpecificationImgId=@Sid ", con);
            cmd.Parameters.AddWithValue("@sts", StatusDrop.Text);
            cmd.Parameters.AddWithValue("@col", ColorDropdown.Text);
            if (ProductImgUpload.HasFile)
            {
                ProductImgUpload.SaveAs(Server.MapPath("~/img/" + ProductImgUpload.FileName));
                path = "~/img/" + ProductImgUpload.FileName;
            }
            else
            {
                path = ProductImg.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@img", path);
            cmd.Parameters.AddWithValue("@Sid", Request.QueryString["Edit"]);
            cmd.ExecuteNonQuery();

            con.Close();

           

           
            Response.Write("<script>window.opener.location.reload(); window.close();</script>");


           
        }

    }
}