using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

public partial class ecomclient_CheckOut : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;
    DataTable dt;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }

    
    int tltqnt = 0;
    void Addressfill()
    {
        mycon();

        if (Session["User"] != null)
        {
            cmd = new SqlCommand("select * from ShippingTbl where UserId=@uid ", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            AdressFillRep.DataSource = ds;
            AdressFillRep.DataBind();
        }
      

      

            con.Close();
    }

    void filldata()
    {
        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("SELECT pro.ProImg,pro.ProductName,pro.ProductPrice,SUM(cart.Qty) AS TotalQty,SUM(cart.Qty*pro.ProductPrice) as TotalAmount,cart.ProductId FROM ProductTBL AS pro JOIN CartTbl AS cart ON pro.ProductId = cart.ProductId WHERE cart.UserId =@uid GROUP BY pro.ProductId, pro.ProductName,pro.ProImg,pro.ProductPrice,cart.ProductId", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            orderSummery.DataSource = dt;
            orderSummery.DataBind();

            if (dt.Rows.Count > 0)
            {
                int totl = 0;

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    totl += Convert.ToInt32(dt.Rows[i]["TotalAmount"].ToString());
                    tltqnt +=Convert.ToInt32(dt.Rows[i]["TotalQty"].ToString());

                }
                Label1.Text = totl.ToString();

                if (totl > 500)
                {
                    grandTotal.Text = Convert.ToString(totl - 50);

                }
                else
                {
                    grandTotal.Text = totl.ToString();

                }

            }

            con.Close();
        }
    }
    void pymentfill()
    {
        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("SELECT pro.ProImg,pro.ProductName,pro.ProductPrice,SUM(cart.Qty) AS TotalQty,SUM(cart.Qty*pro.ProductPrice) as TotalAmount,cart.ProductId FROM ProductTBL AS pro JOIN CartTbl AS cart ON pro.ProductId = cart.ProductId WHERE cart.UserId =@uid GROUP BY pro.ProductId, pro.ProductName,pro.ProImg,pro.ProductPrice,cart.ProductId", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);


            if (dt.Rows.Count > 0)
            {
                int totl = 0;
                int totalqnt = 0;

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    totl += Convert.ToInt32(dt.Rows[i]["TotalAmount"].ToString());
                    totalqnt=Convert.ToInt32(dt.Rows[i]["TotalQty"].ToString());

                }
                subTotal.Text = totl.ToString();
               

                if (totl > 500)
                {
                    totalPaymenst.Text = Convert.ToString(totl - 50);

                }
                else
                {
                    totalPaymenst.Text = totl.ToString();
                    

                }


            }

            con.Close();
        }
    }

   

    protected void Page_Load(object sender, EventArgs e)
    {
        Addressfill();
        filldata();
        pymentfill();
    }
    protected void btnAddNew_Click(object sender, EventArgs e)
    {
        Response.Redirect("AddressFrom.aspx");
    }
  
 
    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        mycon();

        string UserEmailAdress = "";
      
        string subject = "Ecommerce site Order";

       

        //Email sender ------------------------------------------------------
        if (Session["User"]!=null)
        {
            //cmd = new SqlCommand("Select * from UserTbl", con);
            cmd = new SqlCommand("select * from UserTbl as uid join OrderTbl as Oid on uid.UserId=Oid.UserId", con);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            

            if (ds.Tables[0].Rows.Count > 0)
            {
                string EmailTemplete = Server.MapPath("~/ecomclient/OderTemplate.html");
                string messageBody = File.ReadAllText(EmailTemplete);
                messageBody = messageBody.Replace("[UserName]", ds.Tables[0].Rows[0]["Name"].ToString());
                messageBody = messageBody.Replace("[OrderNo.]", ds.Tables[0].Rows[0]["BillNo"].ToString());

                UserEmailAdress = ds.Tables[0].Rows[0]["Email"].ToString();

                if (GmaileSender.sendMail(UserEmailAdress, subject, messageBody) == true)
                {
                    //Response.Write("<script>alert('Male send')</script>");
                }
                else
                {
                    Response.Write("<script>alert(' Mail Error')</script>");

                }
            }
        }


        //Order Table ----------------------------Insert Code-------------------------------------
 

        string shipId = "";
     

        string selectedAddressID = Request.Form["AddressSelect"];
        if (!string.IsNullOrEmpty(selectedAddressID))
        {


            shipId = selectedAddressID;
        }
        string pymentMethod = "";


        if (selectedAddressID != null)
        {
            cmd = new SqlCommand("insert into OrderTbl values(@Bino,@shipId,@udi,@total,@totalQnt,@pyType,getdate()) ", con);
            cmd.Parameters.AddWithValue("@Bino", System.DateTime.Now.ToString("yyyymmddhhmmssff"));




            cmd.Parameters.AddWithValue("@shipId", shipId);
            cmd.Parameters.AddWithValue("@udi", Session["User"]);
            cmd.Parameters.AddWithValue("@total", totalPaymenst.Text);

            cmd.Parameters.AddWithValue("@totalQnt", tltqnt);
            if (rbRazorpay.Checked)
            {
                pymentMethod = "UPI";
            }
            else if (rbCOD.Checked)
            {
                pymentMethod = "COD";
            }
            cmd.Parameters.AddWithValue("@pyType", pymentMethod);

            cmd.ExecuteNonQuery();


            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertMessage", "alert('Order successfully');", true);

            Response.Write("<Script>alert('Order successfully')</Script>");

        }
        else if (selectedAddressID == null)
        {
            Response.Write("<script>alert('Please select aney address')</script>");
        }

    

        //Order Datail Table ----------------------insert code--------------------

        int proid=0;
        int price=0;
        int qnt=0;
        int totl=0;
        int orId=0;

        //cmd = new SqlCommand("select proTbl.ProductPrice from CartTbl as cat join ProductTBL as proTbl on cat.ProductId=proTbl.ProductId where UserId=@uid", con);
        cmd = new SqlCommand("select cat.ProductId,cat.Qty, proTbl.ProductPrice,odTBL.OrderId,sum(cat.Qty*proTbl.ProductPrice)as total  from CartTbl as cat join ProductTBL as proTbl on cat.ProductId=proTbl.ProductId join OrderTbl as odTBL on odTBL.UserId=cat.UserId  where cat.UserId=@uid group by cat.ProductId,cat.Qty, proTbl.ProductPrice,odTBL.OrderId", con);
        cmd.Parameters.AddWithValue("@uid", Session["User"]);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {

            for (int i = 0; i < dt.Rows.Count; i++)
            {

               
                orId=Convert.ToInt32(dt.Rows[i]["OrderId"].ToString());

                proid = Convert.ToInt32(dt.Rows[i]["ProductId"].ToString());
                price = Convert.ToInt32(dt.Rows[i]["ProductPrice"].ToString());
                qnt = Convert.ToInt32(dt.Rows[i]["Qty"].ToString());
                totl = Convert.ToInt32(dt.Rows[i]["total"].ToString());


                cmd = new SqlCommand("insert into OrderDetailTbl values(@oId,@proId,@Price,@qnt,@totl) ", con);
                cmd.Parameters.AddWithValue("@oId", orId);
                cmd.Parameters.AddWithValue("@proId", proid);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("qnt", qnt);
                cmd.Parameters.AddWithValue("@totl", totl);




                cmd.ExecuteNonQuery();


            }

        }

       
        con.Close();

      
    }
}