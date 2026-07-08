using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class Admin_SpecificationOptionForm : System.Web.UI.Page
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

    void SpecificationDropFill()
    {
        mycon();

        cmd = new SqlCommand("Select * from SpecificationTypeTBL where SpecifiType='Option' ", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        SpecificationOptionDrop.DataSource = ds;
        SpecificationOptionDrop.DataTextField = "SpecifiName";
        SpecificationOptionDrop.DataValueField = "SpecificationID";
        SpecificationOptionDrop.DataBind();
        con.Close();
        SpecificationOptionDrop.Items.Insert(0, "------Select value-------");
        SpecificationOptionDrop.Items[0].Value = "";
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            SpecificationDropFill();
            if (Request.QueryString["SpacificationOptionId"] != null)
            {
                mycon();

                cmd = new SqlCommand("select * from SpecificationOptionTBL where SpeficationOpId=@SpeOp", con);
                cmd.Parameters.AddWithValue("@SpeOp", Request.QueryString["SpacificationOptionId"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    SpecificationOptionDrop.Text = ds.Tables[0].Rows[0]["SpacificationOption"].ToString();
                    SpaciValueText.Text = ds.Tables[0].Rows[0]["SpecificationValue"].ToString();
                    statusDrop.Text = ds.Tables[0].Rows[0]["SpacificationStatus"].ToString();

                }

                submitBtn.Text = "Update";

                con.Close();
            }
        }
    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        mycon();
        if (Request.QueryString["SpacificationOptionId"] == null)
        {
            cmd = new SqlCommand("Select * from SpecificationOptionTBL where SpecificationValue=@snm ", con);
            cmd.Parameters.AddWithValue("@snm", SpaciValueText.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["SpecificationValue"].ToString() == SpaciValueText.Text)
                {

                    Response.Write("<script>alert('Value  allready exist')</script>");

                }
            }

            

            else
	{


            cmd = new SqlCommand("Insert into SpecificationOptionTBL values(@SODrop,@SOValue,@SOSts) ", con);
            cmd.Parameters.AddWithValue("@SODrop", SpecificationOptionDrop.Text);
            cmd.Parameters.AddWithValue("@SOValue", SpaciValueText.Text);
            cmd.Parameters.AddWithValue("@SOSts", statusDrop.Text);


            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('data insert')</script>");
        }
            
        }

        else if (Request.QueryString["SpacificationOptionId"] != null)
        {

            cmd = new SqlCommand("Select * from SpecificationOptionTBL where SpecificationValue=@snm and SpeficationOpId != @sid", con);
            cmd.Parameters.AddWithValue("@sid", Request.QueryString["SpacificationOptionId"].ToString());
            cmd.Parameters.AddWithValue("@snm", SpaciValueText.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["SpecificationValue"].ToString() == SpaciValueText.Text)
                {

                    Response.Write("<script>alert('Value allready exist')</script>");

                }
            }

            else
	{

	
            cmd = new SqlCommand("Update SpecificationOptionTBL set SpacificationOption=@SODrop,SpecificationValue=@SOValue,SpacificationStatus=@SOSts where SpeficationOpId=@SoId", con);
          
            cmd.Parameters.AddWithValue("@SODrop", SpecificationOptionDrop.Text);
            cmd.Parameters.AddWithValue("@SOValue", SpaciValueText.Text);
            cmd.Parameters.AddWithValue("@SOSts", statusDrop.Text);
            cmd.Parameters.AddWithValue("@SoId", Request.QueryString["SpacificationOptionId"]);


            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('data Update')</script>");
        }
        }
        con.Close();

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        SpecificationOptionDrop.SelectedIndex = 0;
        SpaciValueText.Text = "";
        statusDrop.SelectedIndex = 0;

    }
}