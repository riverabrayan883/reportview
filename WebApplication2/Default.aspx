<%@ Page Title="Home Page" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="WebApplication2._Default" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms" 
    Namespace="Microsoft.Reporting.WebForms" 
    TagPrefix="rsweb" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <asp:Button ID="BtnVer"  CssClass="btn btn-primary" runat="server" Text="ver reporte" />
            </ContentTemplate>
        </asp:UpdatePanel>
   
        

        
        <div class="modal fade" id="modalReporte" tabindex="-1">
            <div class="modal-dialog modal-xl modal-dialog-centered">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title">Reporte</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">                        
                        <rsweb:ReportViewer ID="ReportViewer1" runat="server"
                            Width="100%" Height="500px"
                            ProcessingMode="Local">
                        </rsweb:ReportViewer>                        
                    </div>

                </div>
            </div>
        </div>

    </main>
</asp:Content>