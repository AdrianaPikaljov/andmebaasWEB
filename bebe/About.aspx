<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="bebe.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h1 id="title"><%: Title %>Lisa film</h1>
        <p>
            <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyNames="piletID" DataSourceID="SqlDataSource1_lisafilm" DefaultMode="Insert" GridLines="Vertical" Height="50px" Width="125px">
                <AlternatingRowStyle BackColor="#DCDCDC" />
                <EditRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                <Fields>
                    <asp:BoundField DataField="piletID" HeaderText="piletID" InsertVisible="False" ReadOnly="True" SortExpression="piletID" />
                    <asp:BoundField DataField="filmiNimi" HeaderText="filmiNimi" SortExpression="filmiNimi" />
                    <asp:BoundField DataField="ostukuupäev" HeaderText="ostukuupäev" SortExpression="ostukuupäev" />
                    <asp:BoundField DataField="hind" HeaderText="hind" SortExpression="hind" />
                    <asp:TemplateField HeaderText="filmizanrID" SortExpression="filmizanrID">
                        <EditItemTemplate>
                            <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("filmizanrID") %>'></asp:TextBox>
                        </EditItemTemplate>
                        <InsertItemTemplate>
                            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1_lisazanr" DataTextField="filmizanr" DataValueField="filmizanrID" SelectedValue='<%# Bind("filmizanrID") %>'>
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource1_lisazanr" runat="server" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" DeleteCommand="DELETE FROM [filmiZanr] WHERE [filmizanrID] = @filmizanrID" InsertCommand="INSERT INTO [filmiZanr] ([filmizanr]) VALUES (@filmizanr)" SelectCommand="SELECT [filmizanr], [filmizanrID] FROM [filmiZanr]" UpdateCommand="UPDATE [filmiZanr] SET [filmizanr] = @filmizanr WHERE [filmizanrID] = @filmizanrID">
                                <DeleteParameters>
                                    <asp:Parameter Name="filmizanrID" Type="Int32" />
                                </DeleteParameters>
                                <InsertParameters>
                                    <asp:Parameter Name="filmizanr" Type="String" />
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="filmizanr" Type="String" />
                                    <asp:Parameter Name="filmizanrID" Type="Int32" />
                                </UpdateParameters>
                            </asp:SqlDataSource>
                        </InsertItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Bind("filmizanrID") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField CancelText="Tühista" InsertText="Lisa" ShowInsertButton="True" />
                </Fields>
                <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
            </asp:DetailsView>
            <asp:SqlDataSource ID="SqlDataSource1_lisafilm" runat="server" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" DeleteCommand="DELETE FROM [piletiMüük] WHERE [piletID] = @piletID" InsertCommand="INSERT INTO [piletiMüük] ([filmiNimi], [ostukuupäev], [hind], [filmizanrID]) VALUES (@filmiNimi, @ostukuupäev, @hind, @filmizanrID)" SelectCommand="SELECT * FROM [piletiMüük]" UpdateCommand="UPDATE [piletiMüük] SET [filmiNimi] = @filmiNimi, [ostukuupäev] = @ostukuupäev, [hind] = @hind, [filmizanrID] = @filmizanrID WHERE [piletID] = @piletID">
                <DeleteParameters>
                    <asp:Parameter Name="piletID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="filmiNimi" Type="String" />
                    <asp:Parameter Name="ostukuupäev" Type="DateTime" />
                    <asp:Parameter Name="hind" Type="Decimal" />
                    <asp:Parameter Name="filmizanrID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="filmiNimi" Type="String" />
                    <asp:Parameter Name="ostukuupäev" Type="DateTime" />
                    <asp:Parameter Name="hind" Type="Decimal" />
                    <asp:Parameter Name="filmizanrID" Type="Int32" />
                    <asp:Parameter Name="piletID" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
    </p>
    </main>
</asp:Content>
