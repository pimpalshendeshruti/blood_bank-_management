<%
if(null!=session.getAttribute("user")){
}else{
response.sendRedirect("/logout");}

response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>