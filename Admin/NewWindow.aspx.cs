using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_NewWindow : System.Web.UI.Page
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
    void SpecificationTypeDrop()
    {
      


        mycon();
        cmd = new SqlCommand("Select * from SpecificationTypeTBL ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        SpecificationTypeDropdown.DataSource = ds;
        SpecificationTypeDropdown.DataTextField = "SpecifiName";
        SpecificationTypeDropdown.DataValueField = "SpecificationID";
        SpecificationTypeDropdown.DataBind();
        con.Close();
        SpecificationTypeDropdown.Items.Insert(0, "--------Select Value-------");
        SpecificationTypeDropdown.Items[0].Value = "";
        
    }

    void SpecificationOptionDropList()
    {
        mycon();
        //Text condition -----------------------------
        cmd = new SqlCommand("Select * from SpecificationTypeTBL where SpecificationID=@spName ", con);
        cmd.Parameters.AddWithValue("@spName", SpecificationTypeDropdown.Text);
        //cmd.Parameters.AddWithValue("@Stype", "Text");
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            string name = "";
            PanelDrop.Visible = true;
            name = ds.Tables[0].Rows[0]["SpecifiType"].ToString();
            PanelText.Visible = false;

            cmd = new SqlCommand("Select * from SpecificationOptionTBL where SpacificationOption=@SpeOp  ", con);
            cmd.Parameters.AddWithValue("@SpeOp", SpecificationTypeDropdown.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            SpecificationOptionDrop.DataSource = ds;
            SpecificationOptionDrop.DataTextField = "SpecificationValue";
            SpecificationOptionDrop.DataValueField = "SpeficationOpId";
            SpecificationOptionDrop.DataBind();

            SpecificationOptionDrop.Items.Insert(0, "--------Select Value-------");
            SpecificationOptionDrop.Items[0].Value = "";


           if (name=="Text")
           {
               PanelText.Visible = true;
               PanelDrop.Visible = false;
               
           }

        }

      



        con.Close();

     }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            SpecificationTypeDrop();

            if (Request.QueryString["Edit"] != null)
            {

                mycon();
                cmd = new SqlCommand("Select * from SpecificationProduct where SpecificationProductId=@SproducId ", con);
                cmd.Parameters.AddWithValue("@SproducId", Request.QueryString["Edit"]);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count>0)
                {
                    SpecificationTypeDropdown.Text = ds.Tables[0].Rows[0]["SpecificationType"].ToString();
                    //SpecificationOptionDrop.Text = ds.Tables[0].Rows[0]["SpecificationOption"].ToString();
                    StatusDrop.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    Filltext.Text = ds.Tables[0].Rows[0]["SpecificationTxt"].ToString();
                    SpecificationOptionDropList();
                }

                con.Close();
                submitBtn.Text = "Update";
            }

        }
    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        

        if (Request.QueryString["Edit"]  == null)
        {
          mycon();


         

          //cmd = new SqlCommand("Select * from SpecificationTypeTBL where SpecifiName=@Snm  ", con);
          //cmd.Parameters.AddWithValue("@Snm", SpecificationTxt.Text);
          //da = new SqlDataAdapter(cmd);
          //ds = new DataSet();
          //da.Fill(ds);
          //if (ds.Tables[0].Rows.Count > 0)
          //{
          //    if (ds.Tables[0].Rows[0]["SpecifiName"].ToString() == SpecificationTxt.Text)
          //    {

          //        Response.Write("<script>alert('Specification name allready exist')</script>");

          //    }
          //}

         
              cmd = new SqlCommand("Insert into SpecificationProduct values(@SType,@Soption,@Sts,@pid,@spTxt)  ", con);
              cmd.Parameters.AddWithValue("@SType", SpecificationTypeDropdown.Text);
              cmd.Parameters.AddWithValue("@Soption", SpecificationOptionDrop.Text);
              cmd.Parameters.AddWithValue("@Sts", StatusDrop.Text);
              cmd.Parameters.AddWithValue("@pid", Request.QueryString["ProdId"]);
              cmd.Parameters.AddWithValue("@spTxt", Filltext.Text);



              cmd.ExecuteNonQuery();
              Response.Write("<script>window.opener.location.reload(); window.close();</script>");
          


         
        con.Close();
        }
     

        else if (Request.QueryString["Edit"] != null)
        {
            mycon();

            cmd = new SqlCommand("Update SpecificationProduct set SpecificationType=@sType,SpecificationOption=@soptiion,Status=@sts where SpecificationProductId=@sPid ", con);
            cmd.Parameters.AddWithValue("@sType", SpecificationTypeDropdown.Text);
            cmd.Parameters.AddWithValue("@soptiion", SpecificationOptionDrop.Text);
            cmd.Parameters.AddWithValue("@sts", StatusDrop.Text);
            cmd.Parameters.AddWithValue("@sPid", Request.QueryString["Edit"]);
            cmd.ExecuteNonQuery();

            con.Close();
            Response.Write("<script>window.opener.location.reload(); window.close();</script>");


        }

        
    }
    protected void SpecificationTypeDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {
        SpecificationOptionDropList();
    }
}