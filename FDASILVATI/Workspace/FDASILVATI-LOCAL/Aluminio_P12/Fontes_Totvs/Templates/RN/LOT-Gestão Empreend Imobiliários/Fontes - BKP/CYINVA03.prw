#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA03  º Autor ³ Mauricio Canalle   º Data ³  03/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de imoveis                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template Gestao Imobiliaria                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CYINVA03()

Local aCores    := {	{'LE8_STATUS=="LV"', 'ENABLE' },;                       
       					{'LE8_STATUS=="CA"', 'DISABLE' },; 
				      	{'LE8_STATUS=="ES"', 'BR_PRETO'   },; 
				      	{'LE8_STATUS=="ST"', 'BR_PINK'   },;
				      	{'LE8_STATUS=="SD"', 'BR_MARRON'  },;
				      	{'LE8_STATUS=="RT"', 'BR_AZUL'},;
				      	{'LE8_STATUS=="RE"', 'BR_AMARELO'} }
      	
ChkTemplate("LOT")
      	
Private cCadastro := "Cadastro de Imoveis"

Private aRotina := { 	{"Pesquisar","AxPesqui",0,1} ,;
		             	{"Visualizar","AxVisual",0,2} ,;
			            {"Incluir","T_AIncImv",0,3} ,;
             			{"Alterar","AxAltera",0,4} ,;
    			        {"Excluir","AxDeleta",0,5} ,;
             			{"Desmembrar","T_cyinva02",0,6} ,;
             			{"Exportar","T_cyinva06",0,7} ,;
             			{"Importar","T_cyinva06",0,8} ,;
             			{"Legenda","T_AxLeg",0,9} }             

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate

dbSelectArea("LE8")
dbSetOrder(1)

mBrowse( 6,1,22,75,"LE8",,,,,,aCores )

Return NIL  

// Legenda do cadastro 
Template Function AxLeg()
Local aLegenda := {	{"ENABLE"		,"Livre"},; 
                	{"BR_AMARELO"	,"Reservado"},; 
                	{"DISABLE"   	,"Contrato"},; 
                	{"BR_PRETO" 	,"Escriturado"},; 
         	      	{"BR_AZUL"   	,"Reserva Tecnica"},; 
		         	{"BR_PINK"   	,"Suspenso Temporario"},; 
		         	{"BR_MARRON"  	,"Suspenso Definitivo"}}       
      
      BrwLegenda(cCadastro,"Legenda",aLegenda) //"Legenda"      
Return .T.

// Rotina de inclusao de imoveis
Template Function AIncImv(cAlias,nReg,nOpc)
Local nOpca

nOpca := AxInclui(cAlias,nReg,nOpc,,,,"T_TudOkInc()")
dbSelectArea(cAlias)

Return nOpca
   
// Validacao na gravacao
Template Function TudOkInc()
Local _lRet := .T.

If Len(Alltrim(M->LE8_COD)) == 1 .and. Empty(M->LE8_PREFIX)
   Alert("Informe o campo prefixo.")
   _lRet := .F.
Endif

Return _lRet