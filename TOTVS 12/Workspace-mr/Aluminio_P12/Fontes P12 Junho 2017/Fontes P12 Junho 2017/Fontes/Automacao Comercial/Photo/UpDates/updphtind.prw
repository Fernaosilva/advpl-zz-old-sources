#INCLUDE "Protheus.ch" 
#include "TBICONN.CH"
#include "UPDPHTIND.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdPhtInd     ³ Autor ³   Vendas Clientes     ³ Data ³ 22/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Update para atualizar os indices padroes para o SIGAPHOTO	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPhoto                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                    
User Function UpdPhtInd()

PRIVATE aArqUpd	 := {}
PRIVATE oMainWnd 
                     
Set Dele On
//"Deseja atualizar os indíces do Photo 10? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup da Base de Dados antes da atualização para eventuais falhas de atualização !","Atenção"
lHistorico 	:= MsgYesNo(STR0001,STR0002 )  		
lEmpenho	:= .F.
lAtuMnu		:= .F.                                                                                        

//"Atualizando Base de Dados"
DEFINE WINDOW oMainWnd FROM 0,0 TO 600,700 pixel TITLE STR0003 

ACTIVATE WINDOW oMainWnd MAXIMIZED;
	ON INIT If(lHistorico,(Processa({|| Atuadados()}) , Final(STR0004)),Final(STR0005))    //"Processando"  "Aguarde, atualizando base de dados"  /"Processo finalizado"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Final     ³ Autor ³   Vendas Cliente      ³ Data ³ 04/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra mensagem e finaliza o processo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao da tabela 	                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Final(cMensagem)
 	MsgAlert(cMensagem)
 	oMainWnd:End()	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Atuadados	     ³ Autor ³   Vendas Cliente      ³ Data ³ 04/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a atualizacao dos dados                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao das tabelas	                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Atuadados()
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
local nX		:= 0									//Contador de For
local nI		:= 0									//Contador de For

If ( lOpen := MyOpenSm0Ex() )                                  
             
	dbSelectArea("SM0")
	dbGotop()

	While !Eof()  
		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI,1]))
                
		If (FindFunction("IsKrmsOk") .AND. FindFunction("SetKrms"))  //RAFAEL
			IsKRMSOk(72,SM0->M0_CODIGO+SM0->M0_CODFIL)
		EndIf			

		RpcSetType(2)                                                                                                                                                                                                                                                                                                                                        
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

		AjustaSIX()		
			
		__SetX31Mode(.F.)
		
	  	For nX := 1 To Len(aArqUpd)
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				MsgAlert(__GetX31Trace())
			EndIf
		Next nX		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
  	Next nI 
EndIf 	

Return(.T.)                       
                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSIX ³ Autor ³     Vendas Cliente    ³ Data ³ 04/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o SIX.									          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao da tabela                                 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSIX()

Local nI		:= 0			// Contador de For
Local nJ		:= 0			// Contador de For
Local aEstrut   := {}			// Array
Local aSIX		:= {}   		// SIX
Local lAchou	:= .F.

aEstrut := {	"INDICE"   , "ORDEM"    , "CHAVE" , "DESCRICAO" ,;
				"DESCSPA"  , "DESCENG"  , "PROPRI" , "F3 "      ,;
				"NICKNAME" , "SHOWPESQ"}

//         INDICE ORDEM CHAVE                                                                                             DESCRICAO                                                                 DESCSPA                                                                 DESCENG                                                               PROPRI     F3      NICKNAME      SHOWPESQ
Aadd(aSIX,{"SA1" ," " ,"A1_FILIAL+A1_MALADIR+A1_NOME" 														,"MALA DIRETA + Nome" 										   ,"CORREO DIREC + Nombre" 								    ,"MAILING + Name " 													,"U" ,"" ,"KEXSA13" ,"S" })
Aadd(aSIX,{"SA1" ," " ,"A1_FILIAL+A1_ATIVIDA+A1_COD+A1_LOJA" 												,"C. Atividade + Codigo + Loja" 							   ,"C. Actividad + Codigo + Tienda" 							,"Activ. Code + Code + Unit" 										,"U" ,"" ,"KEXSA11" ,"S" })
Aadd(aSIX,{"SA1" ," " ,"A1_FILIAL+A1_MSEXP+A1_MSIMP" 														,"Ident.Export + Ident.Import" 								   ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA14" ,"S" })
Aadd(aSIX,{"SA2" ," " ,"A2_FILIAL+A2_CLIGUI+A2_LOJGUI" 														,"Cliente guia + Loja da guia" 								   ,"Cliente guia + Tienda guia" 								,"+"																,"U" ,"" ,"KEXSA22" ,"S" })
Aadd(aSIX,{"SA2" ," " ,"A2_FILIAL+A2_MSEXP+A2_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA23" ,"S" })
Aadd(aSIX,{"SA3" ," " ,"A3_FILIAL+A3_MSEXP+A3_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA31" ,"S" })
Aadd(aSIX,{"SA4" ," " ,"A4_FILIAL+A4_MSEXP+A4_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA41" ,"S" })
Aadd(aSIX,{"SA5" ," " ,"A5_FILIAL+A5_MSEXP+A5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA51" ,"S" })
Aadd(aSIX,{"SA6" ," " ,"A6_FILIAL+A6_MSEXP+A6_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA62" ,"S" })
Aadd(aSIX,{"SA7" ," " ,"A7_FILIAL+A7_MSEXP+A7_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSA71" ,"S" })
Aadd(aSIX,{"SAB" ," " ,"AB_FILIAL+AB_MSEXP+AB_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAB1" ,"S" })
Aadd(aSIX,{"SAD" ," " ,"AD_FILIAL+AD_MSEXP+AD_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAD1" ,"S" })
Aadd(aSIX,{"SAE" ," " ,"AE_FILIAL+AE_MSEXP+AE_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAE1" ,"S" })
Aadd(aSIX,{"SAF" ," " ,"AF_FILIAL+AF_MSEXP+AF_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAF1" ,"S" })
Aadd(aSIX,{"SAH" ," " ,"AH_FILIAL+AH_MSEXP+AH_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAH1" ,"S" })
Aadd(aSIX,{"SAL" ," " ,"AL_FILIAL+AL_MSEXP+AL_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAL1" ,"S" })
Aadd(aSIX,{"SAO" ," " ,"AO_FILIAL+AO_MSEXP+AO_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSAO1" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP1)" 															,"Data 1 tmp"                                                  ,"Fecha 1 tmp"                                               ,"Eff. Date 1" 				 										,"U" ,"" ,"KEXSB01" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP2)" 															,"Data 2 tmp"                                                  ,"Fecha 2 tmp"                                               ,"Eff. Date 2" 				 										,"U" ,"" ,"KEXSB02" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP3)" 															,"Data 3 tmp"                                                  ,"Fecha 3 tmp"                                               ,"Eff. Date 3" 				 										,"U" ,"" ,"KEXSB03" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP4)" 															,"Data 4 tmp"                                                  ,"Fecha 4 tmp"                                               ,"Eff. Date 4" 						 								,"U" ,"" ,"KEXSB04" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP5)" 														,"Data 5 tmp"                                                  ,"Fecha 5 tmp"                                               ,"Eff. Date 5" 				 										,"U" ,"" ,"KEXSB05" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP6)" 															,"Data 6 tmp"                                                  ,"Fecha 6 tmp"                                               ,"Eff. Date 6" 				 										,"U" ,"" ,"KEXSB06" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP7)" 															,"Data 7 tmp"                                                  ,"Fecha 7 tmp"                                               ,"Eff. Date 7" 						 								,"U" ,"" ,"KEXSB07" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP8)" 															,"Data 8 tmp"                                                  ,"Fecha 8 tmp"                                               ,"Eff. Date 8" 				 										,"U" ,"" ,"KEXSB08" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+DTOS(B0_DATMP9)" 															,"Data 9 tmp" 												   ,"Fecha 9 tmp"                                               ,"Eff. Date 9" 				 										,"U" ,"" ,"KEXSB09" ,"S" })
Aadd(aSIX,{"SB0" ," " ,"B0_FILIAL+B0_MSEXP+B0_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB010","S" })
Aadd(aSIX,{"SB1" ," " ,"B1_FILIAL+B1_CATKIEX" 																,"Cod.SubCat." 												   ,"Cod.SubCat." 												,"SubCat.Code" 				 										,"U" ,"" ,"KEXSB12" ,"S" })
Aadd(aSIX,{"SB5" ," " ,"B5_FILIAL+B5_MSEXP+B5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB51" ,"S" })
Aadd(aSIX,{"SB6" ," " ,"B6_FILIAL+B6_MSEXP+B6_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB61" ,"S" })
Aadd(aSIX,{"SB7" ," " ,"B7_FILIAL+B7_MSEXP+B7_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB71" ,"S" })
Aadd(aSIX,{"SB8" ," " ,"B8_FILIAL+B8_MSEXP+B8_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB81" ,"S" })
Aadd(aSIX,{"SB9" ," " ,"B9_FILIAL+B9_MSEXP+B9_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSB91" ,"S" })
Aadd(aSIX,{"SBA" ," " ,"BA_FILIAL+BA_MSEXP+BA_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSBA1" ,"S" })
Aadd(aSIX,{"SBD" ," " ,"BD_FILIAL+BD_MSEXP+BD_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSBD1" ,"S" })
Aadd(aSIX,{"SBF" ," " ,"BF_FILIAL+BF_MSEXP+BF_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSBF1" ,"S" })
Aadd(aSIX,{"SBJ" ," " ,"BJ_FILIAL+BJ_MSEXP+BJ_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSBJ1" ,"S" })
Aadd(aSIX,{"SBK" ," " ,"BK_FILIAL+BK_MSEXP+BK_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSBK1" ,"S" })
Aadd(aSIX,{"SBM" ," " ,"BM_FILIAL+BM_MSEXP+BM_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSBM2" ,"S" })
Aadd(aSIX,{"SC0" ," " ,"C0_FILIAL+C0_MSEXP+C0_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSC01" ,"S" })
Aadd(aSIX,{"SC1" ," " ,"C1_FILIAL+C1_MSEXP+C1_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSC11" ,"S" })
Aadd(aSIX,{"SC5" ," " ,"C5_FILIAL+C5_MSEXP+C5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSC51" ,"S" })
Aadd(aSIX,{"SC6" ," " ,"C6_FILIAL+C6_MSEXP+C6_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSC62" ,"S" })
Aadd(aSIX,{"SC9" ," " ,"C9_FILIAL+C9_MSEXP+C9_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSC91" ,"S" })
Aadd(aSIX,{"SCR" ," " ,"CR_FILIAL+CR_MSEXP+CR_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSCR1" ,"S" })
Aadd(aSIX,{"SD1" ," " ,"D1_FILIAL+D1_MSEXP+D1_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSD12" ,"S" })
Aadd(aSIX,{"SD1" ," " ,"D1_FILIAL+D1_NFORI+D1_SERIORI+D1_ITEMORI" 											,"Docto. Orig. + Serie Orig. + It.Doc Orig." 				   ,"Fact. Orig. + Serie Orig. + Item Doc Ori" 					,"Original Inv + Series + Item"										,"U" ,"" ,"KEXSD13" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_ENVELO+D2_CLIENV+D2_LOJENV+D2_DOC+D2_SERIE" 							,"Nr. Envelope + Cliente Env. + Loja Envel. + Num. Docto. + Serie" ,"Nº Sobre + Cliente Env. + Tienda Sobre + Num. Doc. + Serie" ,"Envelope Nr. + Env.Customer + Envel. Unit + Doc. Number + Series" 	,"U" ,"" ,"KEXSD23" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_SERIE+D2_DOC+D2_ITEM" 													,"Serie + Num. Docto. + Item" 								   ,"Serie + Num. Doc. + Item" 									,"Series + Doc. Number + Item" 										,"U" ,"" ,"KEXSD24" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_NOTFAT+D2_SERFAT" 														,"Nota Inicial + Serie NF" 									   ,"Fact.inicial + Serie factur" 								,"Nota Inicial " 													,"U" ,"" ,"KEXSD25" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_CLIENTE+D2_LOJA" 														,"Cliente + Loja" 											   ,"Cliente + Tienda" 											,"Customer + Unit" 													,"U" ,"" ,"KEXSD26" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_SERIE+D2_DOC+D2_ITEMPV" 												,"Serie + Num. Docto. + Item do Ped." 						   ,"Serie + Num. Doc. + Item Pedido" 							,"Series + Doc. Number + Order Item" 								,"U" ,"" ,"KEXSD27" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_CLIENTE+D2_LOJA+D2_DOC+D2_SERIE" 										,"Cliente + Loja + Num. Docto. + Serie" 					   ,"Cliente + Tienda + Num. Doc. + Serie" 						,"Customer + Unit + Doc. Number + Series" 							,"U" ,"" ,"KEXSD21" ,"S" })
Aadd(aSIX,{"SD2" ," " ,"D2_FILIAL+D2_MSEXP+D2_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSD28" ,"S" })
Aadd(aSIX,{"SD3" ," " ,"D3_FILIAL+D3_MSEXP+D3_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import" 										,"U" ,"" ,"KEXSD32" ,"S" })
Aadd(aSIX,{"SD4" ," " ,"D4_FILIAL+D4_MSEXP+D4_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSD41" ,"S" })
Aadd(aSIX,{"SD5" ," " ,"D5_FILIAL+D5_MSEXP+D5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSD51" ,"S" })
Aadd(aSIX,{"SD7" ," " ,"D7_FILIAL+D7_MSEXP+D7_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSD71" ,"S" })
Aadd(aSIX,{"SD8" ," " ,"D8_FILIAL+D8_MSEXP+D8_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSD81" ,"S" })
Aadd(aSIX,{"SDA" ," " ,"DA_FILIAL+DA_MSEXP+DA_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSDA1" ,"S" })
Aadd(aSIX,{"SDC" ," " ,"DC_FILIAL+DC_MSEXP+DC_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSDC1" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_CORRENT+E1_NUM" 														,"Sit.Venda CC + No. Titulo" 								   ,"Sit.Venta CC + Num. Titulo" 								,"C/A Sale St. + Bill Number"										,"U" ,"" ,"KEXSE14" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+DTOS(E1_EMISSAO)+E1_PORTADO+E1_AGEDEP" 									,"DT Emissao + Portador + Depositaria" 						   ,"Fch Emision + Portador + Depositaria" 						,"Issue Date + Bearer + Depositary"									,"U" ,"" ,"KEXSE16" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_CLIENTE+E1_LOJA+DTOS(E1_VENCREA)" 										,"Cliente + Loja + Vencto real" 							   ,"Cliente + Tienda + Venc. Real" 							,"Customer + Unit + Real Matur."									,"U" ,"" ,"KEXSE17" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_CLIENTE+E1_LOJA+DTOS(E1_BAIXA)" 										,"Cliente + Loja + DT Baixa" 								   ,"Cliente + Tienda + Fch Cancel." 							,"Customer + Unit + Posting Date"									,"U" ,"" ,"KEXSE11" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_NUM" 																	,"No. Titulo" 												   ,"Num. Titulo" 												,"Bill Number"							 							,"U" ,"" ,"KEXSE12" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_MSFIL+DTOS(E1_EMISSAO)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA" 					,"Filial Orig. + DT Emissao + Nome Cliente + Prefixo + No. Titulo + Parc" ,"Suc. Orig. + Fch Emision + Nomb Cliente + Prefijo + Num. Titulo + Cu" ,"Orig.Branch + Issue Date + Customer + Prefix + Bill Number + Insta"	,"U" ,"" ,"KEXSE18" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_FATURA" 																,"Fatura" 													   ,"Factura" 													,"Invoice"															,"U" ,"" ,"KEXSE19" ,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_MSFIL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO" 										,"Filial Orig. + Prefixo + No. Titulo + Parcela + Tipo" 	   ,"Suc. Orig. + Prefijo + Num. Titulo + Cuota + Tipo" 		,"Orig.Branch + Prefix + Bill Number + Installment + Type"			,"U" ,"" ,"KEXSE110","S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_MSEXP+E1_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSE111","S" })
Aadd(aSIX,{"SE2" ," " ,"E2_FILIAL+E2_MSEXP+E2_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSE22" ,"S" })
Aadd(aSIX,{"SE3" ," " ,"E3_FILIAL+E3_MSEXP+E3_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSE31" ,"S" })
Aadd(aSIX,{"SE4" ," " ,"E4_FILIAL+E4_MSEXP+E4_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSE41" ,"S" })
Aadd(aSIX,{"SE5" ," " ,"E5_FILIAL+E5_PREFIXO+E5_NUMERO" 													,"Prefixo + Titulo" 										   ,"Prefijo + Titulo" 											,"Prefix + Bill"													,"U" ,"" ,"KEXSE51" ,"S" })	
Aadd(aSIX,{"SE5" ," " ,"E5_MSFIL+DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_NUMCHEQ" 					,"Filial + DT Movimen + Banco + Agencia + Conta Banco + Num Cheque" ,"Sucursal + Fch Movimto. + Banco + Agencia + Cuenta Banco + Num. Cheq" ,"Branch + Transact.Dt. + Bank + Agency + Bank Account + Check Numbe"	,"U" ,"" ,"KEXSE53" ,"S" })
Aadd(aSIX,{"SE5" ," " ,"E5_FILIAL+E5_MSEXP+E5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"										,"U" ,"" ,"KEXSE54" ,"S" })
Aadd(aSIX,{"SE5" ," " ,"E5_MSFIL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)+E5_CLIFOR","Filial + Tipo do Doc. + Prefixo + Titulo + Parcela + E5_TIPO+DT Movime" ,"Sucursal + Tipo de Doc. + Prefijo + Titulo + Cuota + E5_TIPO+Fch Mov" ,"Branch + Document Ty. + Prefix + Bill + Installment + E5_TIPO+Tran"	,"U" ,"" ,"KEXSE55" ,"S" })
Aadd(aSIX,{"SE8" ," " ,"E8_FILIAL+E8_MSEXP+E8_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                               		,"U" ,"" ,"KEXSE81" ,"S" })
Aadd(aSIX,{"SEB" ," " ,"EB_FILIAL+EB_MSEXP+EB_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                               		,"U" ,"" ,"KEXSEB1" ,"S" })
Aadd(aSIX,{"SED" ," " ,"ED_FILIAL+ED_MSEXP+ED_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                               		,"U" ,"" ,"KEXSED1" ,"S" })
Aadd(aSIX,{"SEF" ," " ,"EF_FILIAL+EF_PREFIXO+EF_TITULO" 													,"Prefixo + Num. Titulo" 									   ,"Prefijo + Num. Titulo" 									,"Prefix + Bill Number"										 		,"U" ,"" ,"KEXSEF1" ,"S" })
Aadd(aSIX,{"SEF" ," " ,"EF_MSFIL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM" 										,"Filial + Banco + Agencia + Conta + Cheque" 				   ,"Sucursal + Banco + Agencia + Cuenta + Cheque" 			    ,"Branch + Bank + Agency + Account + Check"					 		,"U" ,"" ,"KEXSEF3" ,"S" })
Aadd(aSIX,{"SEF" ," " ,"EF_FILIAL+EF_MSEXP+EF_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                               		,"U" ,"" ,"KEXSEF4" ,"S" })
Aadd(aSIX,{"SES" ," " ,"ES_FILIAL+ES_MSEXP+ES_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                               		,"U" ,"" ,"KEXSES1" ,"S" })
Aadd(aSIX,{"SF1" ," " ,"F1_FILIAL+F1_MSEXP+F1_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSF12" ,"S" })
Aadd(aSIX,{"SF2" ," " ,"F2_FILIAL+F2_MSEXP+F2_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSF23" ,"S" })
Aadd(aSIX,{"SF2" ," " ,"F2_FILIAL+F2_VEND1+DTOS(F2_EMISSAO)+F2_DOC+F2_SERIE" 								,"Vendedor 1 + DT Emissao + Numero + Serie Docto." 			   ,"Vendedor 1 + Fch Emision + N. Documento + Serie Doc." 	    ,"Seller 1 + Issue Date + Document + Series"				  		,"U" ,"" ,"KEXSF24" ,"S" })
Aadd(aSIX,{"SF3" ," " ,"F3_FILIAL+F3_CLIEFOR+F3_LOJA+F3_NFISCAL+F3_SERIE+F3_TES+F3_CFO" 					,"Clien/Fornec + Loja + Nota Fiscal + Serie N.F. + TES + Cod. Fiscal" ,"Clien/Provee + Tienda + Factura + Serie Fact. + TES + Cod. Fiscal" ,"Custom/Suppl + Unit + Invoice + Series +  + Fiscal Code    ","U" ,"" ,"KEXSF39" ,"S" })
Aadd(aSIX,{"SF4" ," " ,"F4_FILIAL+F4_MSEXP+F4_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                              	 	,"U" ,"" ,"KEXSF41" ,"S" })
Aadd(aSIX,{"SF5" ," " ,"F5_FILIAL+F5_MSEXP+F5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                              		,"U" ,"" ,"KEXSF51" ,"S" })
Aadd(aSIX,{"SF7" ," " ,"F7_FILIAL+F7_MSEXP+F7_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                              		,"U" ,"" ,"KEXSF71" ,"S" })
Aadd(aSIX,{"SF8" ," " ,"F8_FILIAL+F8_MSEXP+F8_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSF81" ,"S" })
Aadd(aSIX,{"SF9" ," " ,"F9_FILIAL+F9_MSEXP+F9_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSF91" ,"S" })
Aadd(aSIX,{"SFA" ," " ,"FA_FILIAL+FA_MSEXP+FA_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSFA1" ,"S" })
Aadd(aSIX,{"SFB" ," " ,"FB_FILIAL+FB_MSEXP+FB_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSFB1" ,"S" })
Aadd(aSIX,{"SFC" ," " ,"FC_FILIAL+FC_MSEXP+FC_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSFC1" ,"S" })
Aadd(aSIX,{"SFK" ," " ,"FK_FILIAL+FK_MSEXP+FK_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSFK1" ,"S" })
Aadd(aSIX,{"SG1" ," " ,"G1_FILIAL+G1_MSEXP+G1_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSG11" ,"S" })
Aadd(aSIX,{"SGA" ," " ,"GA_FILIAL+GA_MSEXP+GA_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSGA1" ,"S" })
Aadd(aSIX,{"SL2" ," " ,"L2_FILIAL+L2_SERIE+L2_DOC+L2_ITEM" 													,"Serie NF + Nota NF + Numero Item" 						   ,"Serie Fact. + Num. Factura + Num. Item" 					,"Series + Invoice + Item Number"							  		,"U" ,"" ,"KEXSL22" ,"S" })
Aadd(aSIX,{"SL2" ," " ,"L2_FILIAL+L2_MSEXP+L2_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSL23" ,"S" })
//RAFAEL
Aadd(aSIX,{"SLR" ," " ,"LR_FILIAL+LR_SERIE+LR_DOC+LR_ITEM" 													,"Serie NF + Nota NF + Numero Item" 						   ,"Serie Fact. + Num. Factura + Num. Item" 					,"Series + Invoice + Item Number"							  		,"U" ,"" ,"KEXSL22" ,"S" })
Aadd(aSIX,{"SLR" ," " ,"LR_FILIAL+LR_MSEXP+LR_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSL23" ,"S" })
//RAFAEL
Aadd(aSIX,{"SL3" ," " ,"L3_FILIAL+L3_MSEXP+L3_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSL31" ,"S" })
Aadd(aSIX,{"SL4" ," " ,"L4_FILIAL+L4_MSEXP+L4_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSL41" ,"S" })
Aadd(aSIX,{"SL4" ," " ,"L4_FILIAL+L4_NUM+DTOS(L4_DATA)+L4_FORMA+L4_ADMINIS+L4_AGENCIA+L4_CONTA+L4_NUMCART" 	,"Num Orcamto + Data Orcamto + Forma Pgto + Administrado + Agencia + Con" ,"Num. Presup. + Fch Presup. + Forma Pago + Admin.Tarjet + Agencia + C" ,"Budget + Budget Date + Payment Mode + Adminis.Card + Branch + Check Ac","U" ,"" ,"KEXSL42" ,"S" })
Aadd(aSIX,{"SL5" ," " ,"L5_FILIAL+L5_MSEXP+L5_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSL51" ,"S" })
Aadd(aSIX,{"SLB" ," " ,"LB_FILIAL+LB_MSEXP+LB_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLB1" ,"S" })
Aadd(aSIX,{"SLC" ," " ,"LC_FILIAL+LC_MSEXP+LC_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLC1" ,"S" })
Aadd(aSIX,{"SLF" ," " ,"LF_FILIAL+LF_MSEXP+LF_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLF1" ,"S" })
Aadd(aSIX,{"SLG" ," " ,"LG_FILIAL+LG_MSEXP+LG_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLG1" ,"S" })
Aadd(aSIX,{"SLH" ," " ,"LH_FILIAL+LH_MSEXP+LH_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLH1" ,"S" })
Aadd(aSIX,{"SLI" ," " ,"LI_FILIAL+LI_MSEXP+LI_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLI1" ,"S" })
Aadd(aSIX,{"SLJ" ," " ,"LJ_FILIAL+LJ_MSEXP+LJ_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLJ1" ,"S" })
Aadd(aSIX,{"SLK" ," " ,"LK_FILIAL+LK_MSEXP+LK_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLK1" ,"S" })
Aadd(aSIX,{"SLL" ," " ,"LL_FILIAL+LL_MSEXP+LL_MSIMP" 														,"Ident.Export + Ident.Import"                                 ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLL1" ,"S" })
Aadd(aSIX,{"SLM" ," " ,"LM_FILIAL+LM_MSEXP+LM_MSIMP" 														,"Ident.Export + Ident.Import" 								   ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"                                		,"U" ,"" ,"KEXSLM1" ,"S" })
Aadd(aSIX,{"SLN" ," " ,"LN_FILIAL+LN_MSEXP+LN_MSIMP" 														,"Ident.Export + Ident.Import" 								   ,"Ident.Export + Ident.Import"                               ,"Ident.Export + Ident.Import"								  		,"U" ,"" ,"KEXSLN1" ,"S" })
Aadd(aSIX,{"SA6" ," " ,"DTOS(A6_DATAFCH)"            														,"Data Fechame"												   ,"Fch Cierre"															,"Closing Date"														    ,"U"		," "	,"KEXSA61"	,"S" })
Aadd(aSIX,{"SB1" ," " ,"B1_FILIAL+B1_MSEXP+B1_MSIMP" 														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"									        ,"U"		," "	,"KEXSB11"	,"S" })
Aadd(aSIX,{"SB2" ," " ,"B2_FILIAL+B2_MSEXP+B2_MSIMP" 														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSB21"	,"S" })
Aadd(aSIX,{"SB4" ," " ,"B4_FILIAL+B4_MSEXP+B4_MSIMP" 														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSB41"	,"S" })
Aadd(aSIX,{"SBE" ," " ,"BE_FILIAL+BE_MSEXP+BE_MSIMP"               											,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSBE1"	,"S" })
Aadd(aSIX,{"SC2" ," " ,"C2_FILIAL+C2_MSEXP+C2_MSIMP"               											,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSC21"	,"S" })
Aadd(aSIX,{"SC6" ," " ,"C6_FILIAL+C6_ENVELO+C6_CLI+C6_LOJA+C6_ITEM"											,"Nr. Envelope + Cliente + Loja + Item"						   ,"Nº Sobre + Cliente + Tienda + Item"									,"Envelope Nr. + Customer + Unit + Item"								,"U"		," "	,"KEXSC61"	,"S" })
Aadd(aSIX,{"SC7" ," " ,"C7_FILIAL+C7_MSEXP+C7_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSC71"	,"S" })
Aadd(aSIX,{"SDB" ," " ,"DB_FILIAL+DB_MSEXP+DB_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSDB1"	,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_TRANSF"																,"Doc.Transf."												   ,"Doc. Transf."															,"Doc.Transf."															,"U"		," "	,"KEXSD19"	,"S" })
Aadd(aSIX,{"SE1" ," " ,"E1_FILIAL+E1_ENVELO"																,"Envelope"													   ,"Sobre"																    ,"Envelope"																,"U"		," "	,"KEXSE13"	,"S" })
Aadd(aSIX,{"SE2" ," " ,"E2_MSFIL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA"					,"Filial + Prefixo + No. Titulo + Parcela + Tipo + Fornecedor + Loja"		,"Sucursal + Prefijo + Num. Titulo + Cuota + Tipo + Proveedor + Tienda"	,"Branch + Prefix + Bill Number + Installment + Type + Supplier + Unit"	,"U"	," "		,"KEXSE21"	,"S" })
Aadd(aSIX,{"SE5" ," " ,"E5_FILIAL+E5_PREFIXO+E5_NUMERO"														,"Prefixo + Titulo"											   ,"Prefijo + Titulo"														,"Prefix + Bill"														,"U"		," "	,"KEXSE51"	,"S" })
Aadd(aSIX,{"SE5" ," " ,"E5_MSFIL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ"			,"Filial + Prefixo + Titulo + Parcela + E5_TIPO+Cli/For + Loja + Sequenc"	,"Sucursal + Prefijo + Titulo + Cuota + E5_TIPO+Clien/Provee + Tienda"	,"Branch + Prefix + Bill + Installment + E5_TIPO+Custom/Suppl + Unit +S","U"	," "		,"KEXSE52"	,"S" })
Aadd(aSIX,{"SEA" ," " ,"EA_FILIAL+EA_MSEXP+EA_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSEA1"	,"S" })
Aadd(aSIX,{"SEH" ," " ,"EH_FILIAL+EH_MSEXP+EH_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSEH1"	,"S" })
Aadd(aSIX,{"SF1" ," " ,"F1_FILIAL+DTOS(F1_EMISSAO)"															,"DT Emissao"												   ,"Fch Emision"															,"Issue Date"															,"U"		," "	,"KEXSF11"	,"S" })
Aadd(aSIX,{"SF2" ," " ,"F2_FILIAL+DTOS(F2_EMISSAO)"															,"DT Emissao"												   ,"Fch Emision"															,"Issue Date"															,"U"		," "	,"KEXSF22"	,"S" })
Aadd(aSIX,{"SF2" ," " ,"F2_FILIAL+F2_ININOTA"																,"NFxCupom"													   ,"FactxCupon"															,"NFxCupom"																,"U"		," "	,"KEXSF21"	,"S" })
Aadd(aSIX,{"SF3" ," " ,"F3_FILIAL+F3_MSEXP+F3_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSF31"	,"S" })
Aadd(aSIX,{"SFI" ," " ,"FI_FILIAL+FI_MSEXP+FI_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSFI1"	,"S" })
Aadd(aSIX,{"SL1" ," " ,"L1_FILIAL+L1_MSEXP+L1_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSL11"	,"S" })
Aadd(aSIX,{"SLQ" ," " ,"LQ_FILIAL+LQ_MSEXP+LQ_MSIMP"														,"Ident.Export + Ident.Import"								   ,"Ident.Export + Ident.Import"											,"Ident.Export + Ident.Import"											,"U"		," "	,"KEXSL11"	,"S" }) //RAFAEL
Aadd(aSIX,{"SL2" ," " ,"L2_FILIAL+L2_ENVELO+L2_CLIENV+L2_LOJENV"											,"Nr. Envelope + Cliente + Loja"							   ,"Nº Sobre + Cliente + Tienda"											,"Envelope Nr. + Customer + Unit"										,"U"		," "	,"KEXSL21"	,"S" })
Aadd(aSIX,{"SLR" ," " ,"LR_FILIAL+LR_ENVELO+LR_CLIENV+LR_LOJENV"											,"Nr. Envelope + Cliente + Loja"							   ,"Nº Sobre + Cliente + Tienda"											,"Envelope Nr. + Customer + Unit"										,"U"		," "	,"KEXSL21"	,"S" }) //RAFAEL
                    

For nI := 1 To Len(aSIX)

	If !Empty(aSIX[nI][1])

		DbSelectArea("SIX")
		SIX->(DbSetOrder(1))

		If DbSeek(aSIX[nI,1])
			While !EOF() .AND. SIX->INDICE == aSIX[nI,1] .AND. !lAchou
				If Alltrim(SIX->NICKNAME) == (aSIX[nI][9])
					lAchou := .T.
				EndIf
				DbSkip()
				Loop
			
			End
			
			If !lAchou 
				aSIX[nI,2] := OrdSIX(aSIX[nI,1])
				lSX3	:= .T.
				RecLock("SIX",.T.)
				For nJ := 1 To Len(aSIX[nI])
					If FieldPos(aEstrut[nJ]) > 0 .And. aSIX[nI,nJ] <> NIL
						FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()

			Else
				lAchou := .F.
			EndIf
		EndIf	
	EndIf

Next nI


Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³   Vendas Cliente     ³ Data ³04/12/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MyOpenSM0Ex()

Local lOpen := .F.		//Indica se conseguiu fazer a abertura
Local nLoop := 0 		//Usada em lacos For...Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a tabela estiver aberta, a fechamos e abrimos novamente|
//³ para garantir que ela seja aberta em modo EXCLUSIVO		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( Select("SM0") )
	SM0->( DbCloseArea() )
EndIf

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select("SM0") )
		dbSetIndex("SIGAMAT.IND")	
		lOpen:= .T.
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen
	//"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !","Atenção"
	MsgStop(STR0006, STR0002) 
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OrdSIX     ³ Autor ³   Vendas Cliente     ³ Data ³04/12/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria cOrdem                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPHOTO                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OrdSIX(cAlias) 
 
Local cOrdem := ""			// Ordem

SIX->(DbSetOrder(1))
SIX->(DbSeek(cAlias,.T.))
While Alltrim(cAlias) == SIX->INDICE
	dbSkip()
Enddo

SIX->(dbSkip(-1))
	
If SIX->(!Eof()) .And. SIX->INDICE == Alltrim(cAlias)
	cOrdem  := Soma1(SIX->ORDEM) 
EndIf                    

Return(cOrdem)
                 
