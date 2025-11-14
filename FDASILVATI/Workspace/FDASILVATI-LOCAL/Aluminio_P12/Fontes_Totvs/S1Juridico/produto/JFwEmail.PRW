#INCLUDE "JFwEmail.ch"
#include "protheus.ch"   
#include "rwmake.ch"
#include "ap5mail.ch"
#include "tbiconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ JFwEmail  ³ Autor ³ Sandro C. Ferreira  ³ Data ³29.06.2011	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envio do aviso de compromissso.                          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function JFwEmail(nOpc,cCodigo)

Local nItem:=0    
Local aArea:=Getarea()
Private cPassword :=GETMV("MV_RELPSW")
Private	cAccount  :=GETMV("MV_RELACNT")
Private	cServer   :=GETMV("MV_RElSERV")
Private	lAuth     :=GETMV("MV_RELAUTH")
Private	cEnvia    :=GETMV("MV_RELFROM")
Private	cPara     := ""
Private lEnvia    := .F.

    
	

		cQryFw:="SELECT DISTINCT NTA_CAJURI, NTA_FILIAL,NSZ_PASTA, NTA_COD, NTA_DTFLWP, NTA_HORA, NTA_CTIPO"
		cQryFw+=" FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NTA')+" NTA, "+RetSqlname('NQN')+" NQN
		//cQryFw+=" WHERE NSZ_FILIAL = '" +cFilFW+"'" 
		//cQryFw+=" AND NTA_FILIAL = '" +cFilFW+"'" 
		//cQryFw+=" AND NQN_FILIAL = '" +cFilFW+"'" 
		cQryFw+=" WHERE NSZ.D_E_L_E_T_ = ' ' "
		cQryFw+=" AND NTA.D_E_L_E_T_ = ' ' "
		cQryFw+=" AND NQN.D_E_L_E_T_ = ' ' "
		cQryFw+=" AND NTA_CAJURI = NSZ_COD AND NTA_CRESUL = NQN_COD"
		cQryFw+=" AND NQN_TIPO = '1' AND NTA_FLAG01 = '2'"   
	If nOpc <> 0
		cQryFw+=" AND NTA_COD = '"+M->NTA_COD+"'"
	Endif
	If nOpc == 0           
    	PERGUNTE(cCodigo,.F.)
		nPar:=MV_PAR01
		Do Case
			Case nPar == 3
				dData:=DataValida(DATE(),'2')
				dData:=(dData-1) 
				ddata:=DataValida(dData,'2')
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA >='"+DTOS(dData)+SUBSTR(TIME(),1,5)+"'" 
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA <='"+DTOS(DATE())+SUBSTR(TIME(),1,5)+"'" 
			Case nPar == 4
				dData:=DataValida(DATE(),'2')
				dData:=(dData-2)            
				ddata:=DataValida(dData,'2')
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA >='"+DTOS(dData)+SUBSTR(TIME(),1,5)+"'" 
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA <='"+DTOS(DATE())+SUBSTR(TIME(),1,5)+"'" 
			Case nPar == 2
				nHr:=HoraToInt(SUBSTR(TIME(),1,5),2)
				nHr:=nHr-12
				cHr:=IntToHora(nHr,2)       
				dData:=DataValida(DATE(),'2')
				If cHr > SUBSTR(TIME(),1,5)
					dData:= dData - 1
				Endif	                    
				ddata:=DataValida(dData,'2')
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA >='"+DTOS(dData)+cHr+"'"
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA <='"+DTOS(DATE())+SUBSTR(TIME(),1,5)+"'"  
			Case nPar == 1
				nHr:=HoraToInt(SUBSTR(TIME(),1,5),2)
				nHr:=nHr-6
				cHr:=IntToHora(nHr,2)       
				dData:=DataValida(DATE(),'2')
				If cHr > SUBSTR(TIME(),1,5)
					dData:= dData - 1
				Endif	                    
				ddata:=DataValida(dData,'2')
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA >='"+DTOS(dData)+cHr+"'"
				cQryFw+=" AND NTA_DTFLWP+NTA_HORA <='"+DTOS(DATE())+SUBSTR(TIME(),1,5)+"'"  
		EndCase		 
	Endif
	cQryFw+=" ORDER BY NTA_DTFLWP, NTA_HORA"            
	cQryFw := ChangeQuery(cQryFw) 

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryFw),"FLW",.T.,.F.)
	dbSelectArea("FLW")  	   
	DBGOTOP()
	WHILE FLW->(!EOF())
	
		cQryPrt:="SELECT NTE_CPART, RD0_EMAIL"
		cQryPrt+=" FROM "+RetSqlname('RD0')+" RD0, "+RetSqlname('NTE')+" NTE"
		//cQryPrt+=" WHERE NTE_FILIAL = '" +cFilFW+"'"  
		//cQryPrt+=" AND RD0_FILIAL = '" +cFilFW+"'"
		cQryPrt+=" WHERE NTE.D_E_L_E_T_ = ' ' "
		cQryPrt+=" AND RD0.D_E_L_E_T_ = ' ' "
		cQryPrt+=" AND NTE_CFLWP = '"+NTA_COD+ "'"
		cQryPrt+=" AND NTE_CPART = RD0_CODIGO"
		cQryPrt+=" AND RD0_EMAIL <> ''" 
		cQryPrt+=" ORDER BY NTE_CPART"
    
		cQryPrt := ChangeQuery(cQryPrt)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPrt),"PRT",.T.,.F.)

		dbSelectArea("PRT")  	   
		DBGOTOP()
		WHILE PRT->(!EOF())
	    	cPara+=AllTrim(RD0_EMAIL)+CHR(59)
			PRT->(dbSkip())
		EndDo
		DBCLOSEAREA("PRT")
		lEnvia := !Empty(cPara)
	
		If lEnvia
			aRet:={}
			AADD(aRet,{STR0001,DTOC(STOD(FLW->NTA_DTFLWP))}) //"Data"
			AADD(aRet,{STR0002,FLW->NTA_HORA}) //"Hora"
			AADD(aRet,{STR0003,RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ->NUQ_NUMPRO"))}) //"Numero do Processo"
			AADD(aRet,{STR0004,RTRIM(FLW->NTA_CAJURI)}) //"Código do Processo"
			cLoc2n:=RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ_CLOC2N"))			
			AADD(aRet,{STR0005,cLoc2n+" - "+RTRIM(Posicione("NQC",1,xFilial("NQC")+cLoc2n,"NQC_DESC"))}) //"Instância"
			cLoc3n:=RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ_CLOC3N"))			
			AADD(aRet,{STR0006,cLoc3n+" - "+RTRIM(Posicione("NQE",1,xFilial("NQE")+cLoc3n,"NQE_DESC"))}) //"Foro"
			AADD(aRet,{STR0007,RTRIM(FLW->NSZ_PASTA)}) //"Pasta"
			AADD(aRet,{STR0008,RTRIM(FLW->NTA_COD)}) //"Cód. Follow-up"
			AADD(aRet,{STR0009,RTRIM(POSICIONE("NQS",1,FLW->NTA_FILIAL+FLW->NTA_CTIPO,"NQS_DESC"))})  //"Tp. Follow-up"
			AADD(aRet,{STR0010,POSICIONE("NTA",1,FLW->NTA_FILIAL+FLW->NTA_COD,"NTA_DESC")}) //"Descrição"
	
			If nOpc == 3
				cAssunto :=STR0011+'Inclusão'+STR0017+RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ->NUQ_NUMPRO")) //" Aviso de Compromisso - Ref. ao Processo: "
			Elseif nopc == 4	
				cAssunto :=STR0011+'Alteração'+STR0017+RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ->NUQ_NUMPRO")) //" Aviso de Compromisso - Ref. ao Processo: "
			Elseif nopc == 5	
				cAssunto :="ATENÇÃO!!. O compromisso "+RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ->NUQ_NUMPRO"))+" foi cancelado."
			else
				cAssunto :=STR0011+STR0017+RTRIM(POSICIONE("NUQ",2,FLW->NTA_FILIAL+FLW->NTA_CAJURI+"1","NUQ->NUQ_NUMPRO")) //" Aviso de Compromisso - Ref. ao Processo: "	
			Endif
		
			cHTML:='<html>'+CHR(13)+CHR(10)   
			cHTML+='    <td width="100%" bordercolor="#FFFFFF" bgcolor="#F7F7F7" ><div align="center"><b>'+cAssunto+'</b></div></td>'+CHR(13)+CHR(10) 
			For nItem:=1 To Len(aRet)
				cTableCab:=aRet[nItem][1]
				cTableItem:= aRet[nItem][2]
				cHTML+='<tr>'+CHR(13)+CHR(10)
				cHTML+='	<td border="0" align="left" width="100%"><font face="Arial, Helvetica, sans-serif"></font><font face="Arial" size="2" '
				cHTML+='color="#19167D" lass="texto"><b>'+cTableCab+':</b></font><font face="Arial" size="2" color="#000000" lass="texto">'+SPACE(2)+cTableItem+'</font></td>'+CHR(13)+CHR(10)
			Next       
			cHTML+='		<tr>'+CHR(13)+CHR(10)
			cHTML+='<table width="100%" border="1" align="center" cellpadding="6" cellspacing="0" bordercolor="#F7F7F7" bgcolor="#F7F7F7" >'+CHR(13)+CHR(10) 
			cHTML+='    <td width="100%" bordercolor="#FFFFFF"><div align="right">Totvs Série 1 Júridico</div></td>'+CHR(13)+CHR(10) 
			cHTML+='</table>'+CHR(13)+CHR(10) 
			cHTML+='</html>'+CHR(13)+CHR(10) 
            
			CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword Result lConectou
			If !lConectou
				Conout(STR0012+cServer) //"Não foi possivel conectar ao servidor de e-mail: "
			Endif

			If lAuth            
				mailauth(cAccount,cPassword)
			Endif

			SEND MAIL FROM cEnvia;
				      TO cPara;
	    			  SUBJECT cAssunto ;
		     		  BODY cHTML ;
	   			      RESULT lEnviado

			If lEnviado
				Conout(STR0013+RTRIM(FLW->NTA_COD)) //"Enviado e-mail referente ao compromisso: "
			Else
				cErro := ""
				GET MAIL ERROR cErro
				Conout(STR0014+RTRIM(FLW->NTA_COD)) //"Erro no envio do e-mail referente ao compromisso: "
				Conout(cErro)
			Endif
   
			DISCONNECT SMTP SERVER Result lDisConectou
		Else 
			Conout(STR0015 +RTRIM(FLW->NTA_COD)+ STR0016) //"Não foi possivel enviar e-mail referente ao compromisso "###",pois não há endereço de e-mail informado"
		Endif

		FLW->(dbSkip())
	EndDo
	FLW->(DBCLOSEAREA())
restarea(aArea)
Return




                       



