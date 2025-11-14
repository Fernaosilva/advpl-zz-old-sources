
#Include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "COLORS.CH"
#include "TCBROWSE.CH"
#include "JPEG.CH"
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSP100   ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPrograma para IMPORTACAO de arquivo do PTU                  ╨╠╠
╠╠╨          Ёpara a base de dados. (A100,..) 			                  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSP100()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local cCodLay       := ""
	Local aDirArq       := {}         
	LOCAL aRet			:= {}
	private cOpeOri     := ""
	private cOpeDes     := ""
	Private nTot202 	:= 0
	Private nTotInc 	:= 0
	Private nTotAlt 	:= 0
	Private nTotExc 	:= 0
	Private nTotRec		:= 0
	Private cLinStr 	:= ""
	Private aCritica	:= {}
	Private cPerg     	:= "PLP100"
	Private aCritGeral	:= {}
	Private cTpBloUsu   := ""
	Private cTpBloImp   := ""
	Private cDtBloImp   := ""
	Private cDirArq     := ""
	Private cNomArq     := ""
	Private aInfoHash   := {}
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAtualiza SX1																						Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	CriaSX1()
	AjustaSXB()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPergunta para selecao de arquivo contrato e subcontrato											Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While .t.
		If Pergunte(cPerg,.T.)
		   cCodLay 	     := mv_par01 //Layout
		   cDirArq	     := Upper(alltrim(mv_par02)) //Nome do Arquivo
		   cTpBloUsu     := mv_par03 //Tp de bloqueio para usuario com data de exclusao
		   cTpBloImp     := mv_par04 //Tp de bloqueio para usuario importado sem data de exclusao (inclusao/alteracao)
		   cDtBloImp     := mv_par05 //Dt de bloqueio                                                                    
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //ЁCheca se os parametros foram todos informados												Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   Do Case 
		      Case Empty(cCodLay)
			      MsgInfo('LayOut Invalido!')
			      Loop
		      Case Empty(cDirArq)
			      MsgInfo('Arquivo Invalido!')
			      Loop
		      Case Empty(cTpBloUsu)
			      MsgInfo('Tp. Bloq. Usu. Bloqueado Invalido!')
			      Loop
		   	  Case Empty(cTpBloImp)
			      MsgInfo('Tp. Bloq. Importacao Invalido!')
			      Loop
		      Case Empty(cTpBloImp)
			      MsgInfo('Dt. Bloq. Importacao Invalido!')
			      Loop                            
			  OtherWise    
			    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    //ЁSepara o nome do arquivo do Diretorio												Ё
			    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aDirArq := DIRECTORY(cDirArq) 								//Matriz com informacoes do arquivo
				If !Empty(aDirArq)
					cNomArq := Upper(aDirArq[1,1]) 								//Pega o Nome do Arquivo
					cDirArq	:= substring(cDirArq,1,(at(cNomArq,cDirArq)-1)) 	//Pega o Diretorio
					If P100CheImp(cNomArq)
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //ЁFuncao principal abre o arquivo informado no layout informado					 	Ё
					    //Ёmostra num browse o resultado		 											 	Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    MsAguarde( {|| aRet := P100AbrArq(cCodLay,cDirArq+cNomArq,1,'ImportaГЦo de BENEFICIARIOS') }, "Aguarde...","Preparando ambiente.", .T.)
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Como dito anteriormente nOp = 1 mostra num browse com checkbox para controle de gravacao	Ё
						//Ё 						nOp = 2 mostra num browse padrao									Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						P100ExibBr(aRet[1],aRet[2],aRet[3],aRet[4],aRet[5],aRet[6],aRet[7])
						
					    Exit
					Endif    
				Else 
				    MsgAlert('Diretorio ou arquivo nao encontrado')
				    Exit
				EndIf	
	   	   EndCase
	   	Else
	   	  Exit   
		EndIf
	EndDo                 
	
Return()

Function P100CheImp(cNomArq)
   Local cSql := ""
   Local lRet := .T.

   cSql := " SELECT 1 FROM "+RetSQLName("BA1")
   cSql += " WHERE BA1_FILIAL = '"+xFilial("BA1")+"'"
   cSql += " AND BA1_ARQEDI = '"+cNomArq+"'"
   cSql += " AND D_E_L_E_T_ = ' ' "
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁExecuta a Query   																		Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   PLSQuery(cSql,"QCARQ")
   If !QCARQ->(Eof())
       MsgInfo('Arquivo jА IMPORTADO!')
	   lRet := .F.
   EndIf
   
   QCARQ->(DbCloseArea())
   
   DbSelectArea("DE9")	


Return(lRet)


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100CriArq╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFuncao para criacao de arquivos txt para o ptu arquivo de   ╨╠╠
╠╠╨          Ёretorno A200 usa o arquivo criado pelo A100                 ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100CriArq(cDirArq,cNomArq)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ёmonta o nome do arquivo																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cNomArq := 'r'+SubString( cNomArq,2,Len(cNomArq) )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ёtenta criar o arquivo																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nH := FCreate( cDirArq+cNomArq  ) 
Return nH

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100AbrArq╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁVerIfica se o arquivo existe e abre						  ╨╠╠
╠╠╨          ЁnOp     - 1 mostra um browse que a funcao ImpExibeBr monta  ╨╠╠
╠╠╨			 Ё		  - 2 mostra a plscrigen							  ╨╠╠
╠╠╨			 Ё		  cTitulo - Titulo da Tela							  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100AbrArq(cCodLay,cNomArq,nOp,cTitulo)
LOCAL aRet := {}
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁProcura o Layout																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DbSelectArea("DE9")
	DE9->(DbSetOrder(1))
	If ! DE9->(msSeek(xFilial("DE9")+cCodLay))
		MsgStop("Layout "+cCodLay+" nЦo encontrado.")
		Return
	EndIf                      
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCheca se o arquivo existe																	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !File( cNomArq )
	  MsgInfo('Arquivo nao EXISTE!')
	  Return
	EndIf    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta matriz que e necessarias para o processamento (cabecalho e linhas do browse)			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRet := P100MatrLA(AllTrim(cCodLay),cNomArq,nOp,cTitulo)
	
	DE9->(dbCloseArea())
	DbSelectArea("DE9")

Return(aRet)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100MatrLA╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFuncao tratar os registro do arquivo de exportacao do		  ╨╠╠
╠╠╨          ЁPTU (A100)											      ╨╠╠
╠╠╨			 ЁObs os campos DE1_IMPVIS,DE1_IMPGRA,DE1_IMPREG,DE1_IMPCAM	  ╨╠╠
╠╠╨			 Ёforam criados para funcionalidade da funcao (dinamicamente) ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//ЁDevido aos campos DE1_IMPVIS,DE1_IMPGRA,DE1_IMPREG,DE1_IMPCAM nЦo terem sido criados nas 
//|versУes atuais, seu conteudo foi colocado no campo DE1_POSCHV  																	
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд

Function P100MatrLA(cCodLay,cArquivo,nOp,cTitulo)        
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																				  Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local cSql          := ""
	Local oDlg                      
	Local nOpc          := 0
	Local ni            := 0                   
	LOCAL nFor			:= 0
	Local cLayOutCampo  := ""
	Local aLayOut 		:= {}    
	Local aLinha		:= {}
	Local aCabecalho	:= {}	    
	Local aCabCam       := {}    
	Local aRet			:= {}   
	Static aArquivoTexto := {}    
	static aErro   		:= {}   
	static nBtnBrw 		:= 1 //Controla cor do botao no browse
	static cLinha       := ""
	static aGrauPa      := {}
	
	BRP->(dbGotop())
	BRP->(dbEval({||aadd(aGrauPa,{BRP->BRP_CODIGO,BRP->BRP_CODPTU,BRP->BRP_SEXO})})) 
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta a matriz aErro com os erros usado na funcao de critica								Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aadd(aErro,{'INC','3201','Benef. Incluso' })
	aadd(aErro,{'ALT','3202','Benef. Alterado' })
	aadd(aErro,{'EXC','3203','Benef. ExcluМdo' })
	aadd(aErro,{'TPL','3204','Benef. Trans. plano' })
	aadd(aErro,{'REC','3205','Trans. CСdigo nЦo efet., Novo cod. existente' })
	aadd(aErro,{'REC','3206','Trans. Plano nЦo efet., Benef. nЦo existente' })
	aadd(aErro,{'ALT','3207','Benef. Reativado' })
	aadd(aErro,{'ALT','3208','Solic. de VIA cartЦo/carteira atendida' })
	aadd(aErro,{'REC','3209','Inc/Alt de Benef. com Plano/Emp. invАlido' })
	aadd(aErro,{'REC','3210','Alt. de dados cadastrais nЦo permitidos' })
	aadd(aErro,{'REC','3211','Alt. ou Exc. de Benef. nЦo existente' }) 
	aadd(aErro,{'REC','3212','Regis. com dados invАlidos' })
	aadd(aErro,{'REC','3213','Inc. de Benef. jА existente' })
	aadd(aErro,{'XXX','XXXX','Erro nao DECLARADO' })
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁQuery para selecionar somente o layout indicado com os devidos campos de gravacao DE1_IMPGRA	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSql := " SELECT DE1_CODREG,DE1_CAMPO,DE1_REGRA,DE1_POSINI,DE1_LAYTAM,"
	cSql += " DE1_POSCHV,DE1_ALIAS FROM "+RetSQLName("DE1") 
	cSql += " WHERE DE1_CODLAY = '"+cCodLay+"'" 
	cSql += " AND DE1_POSCHV <> 'NNN' "         
	cSql += " AND DE1_POSCHV <> '' "         
    cSql += " AND D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY DE1_CODREG,DE1_SEQUEN "    
	PLSQuery(cSql,"QImp")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCheca se tem conteudo para fazer gravacao													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If QImp->(Eof())
	   MsgInfo('NЦo foram informados, campos para GRAVAгцO DO ARQUIVO! (DE1_IMPVIS+DE1_IMPGRA+DE1_IMPREG)')
	   QImp->(DbCloseArea())                  
	   DbSelectArea("DE9")
	   Return
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁInsere na matriz os campos de edicao na tela													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If 'A100' $ cCodLay  
		aadd( aLayOut, { 'R104','Empresa  '		     ,'#1' 			 		 ,'0',0,'SSN,BA1_CODEMP','BA1' } )
		aadd( aLayOut, { 'R104','Contrato/Versao '	 ,'#2A100Cont(cEntrada)' ,'0',0,'SSS,BA1_CONEMP,BA1_VERCON','BA1' } )
		aadd( aLayOut, { 'R104','SubContrato/Versao ','#3A100SCont(cEntrada)','0',0,'SSS,BA1_SUBCON,BA1_VERSUB','BA1' } )
		aadd( aLayOut, { 'R104','Produto/Versao '	 ,'#4A100Prod(cEntrada)' ,'0',0,'SSS,BA1_CODPLA,BA1_VERSAO','BA1' } )
    EndIf		                   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁLeva os registros da query para uma matriz (monta dinamicamente deacordo com a query)		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := 1 to QImp->( FCount() )
		cLayOutCampo += "QImp->"+QImp->(FieldName(nI))+","
	Next	                
	cLayOutCampo := SubString( cLayOutCampo,1,( Len(cLayOutCampo)-1 ) )
	&( 'QImp->( dbEval( {|| aadd( aLayOut, { '+cLayOutCampo+' } ) } ))' )
	QImp->(DbCloseArea())                  
	DbSelectArea("DE9")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁAbre o Arquivo	ja verIficando se tem algum erro											Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Ft_FUse(cArquivo) == -1
	   MsgInfo('NЦo foi possivel ABRIR o ARQUIVO!')
	   Return
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ёvai para primeira Linha do arquivo															Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	FT_FGotop()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicio do While que le linha a linha do arquivo txt											Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	While ( !FT_FEof() )                
		nFor++
		MsProcTxt('Carregando '+Right(cArquivo,12)+'.: '+StrZero(nFor,5))
		ProcessMessage()
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Carrega a linha na matriz																Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		AaDd(aArquivoTexto,{ AllTrim( FT_FREADLN() ) } )          
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Proxima Linha do arquivo																Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FT_FSkip()                      
	EndDo	   
	                                  
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a critica do arquivo deacordo com o layout												Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRet := P100Integr(aLayout,aArquivoTexto)
	 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mostra o resultado num browse																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(aRet)
	   PLSCRIGEN(aRet,{ {"Descricao ","@!",100},{"Item ","@!",30},{"Qtd. no Arquivo ","@!",50},{"Qtd. no Rodape ","@!",50} },"Ocorrencias do processamento ( CRITICA )",nil,nil)
	   Return
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha o Arquivo																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	FT_FUse() 
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pega do arquivo a operadora origem e destino para exibir na tela		    				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cOpeOri := SubString(aArquivoTexto[1,1],16,4) 
	cOpeDes	:= SubString(aArquivoTexto[1,1],12,4)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё inFormativos que vao ser mostradas na tela								    				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cExibMsn1 := "Operadora Origem -> "+cOpeOri+"   Operadora Destino -> "+cOpeDes
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta o conteudo que vai ser exibido no browse 												Ё
	//Ё cada linha tem um matriz com os dados a serem gravados										Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  	aLinha := P100MonLin( aArquivoTexto , aLayOut)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta Cabecalho, tem que ser nesta ordem pois o tamanho da coluna e de acordo com o conteudoЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  	aCabecalho := P100MonCab( aLayout,aLinha )

Return( { aCabecalho,aLinha,cCodLay,cTitulo,cOpeOri,cOpeDes,cExibMsn1,aLayout } )               

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100Integr╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFaz a critica de um arquivo deacordo como layout			  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100Integr(aLayout,aArquivoTexto)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local nI      		:= 0
    Local nJ			:= 0
    LOCAL nFor			:= 0
    Local nPosInicial	:= 0      
    Local nTamanho      := 0      
    Local cCampoGrava	:= ""
    Local cConteudo     := "" 
    Local cDescricao    := ""                                               
    Local cTipRegLay	:= ""
    Local nPos			:= 0
    Local nPosl			:= 0
    Local aCheckLin 	:= {}
    Local aRet			:= {}
    Local cTipReg   	:= SubsTring(AllTrim(aLayOut[Len(aLayout),1]),2,4) 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura o tipo determinado se tudo tiver ok.. vai ser 109,309 ....							Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    nPos := aScan(aArquivoTexto,{|x| SubString(AllTrim(x[1]),9,3) == cTipReg } )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Testa se existe																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If nPos <> 0
    	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Vai ler todo o layout e montar uma martriz para critica									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    For nI := 1 to Len(aLayOut)
    		nFor++
			MsProcTxt('Aplicando Layout.........: '+StrZero(nFor,5))
			ProcessMessage()
	    	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se For do mesmo tipo e o campo do layout permitir aplicar regra	continua			Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        If (cTipReg == SubsTring(AllTrim(aLayOut[nI,1]),2,4) ) .and. SubsTring(aLayout[nI,6],3,1) == 'S'
     	       cTipRegLay  := ''
        	   nPosInicial := Val( aLayOut[nI,4] )
			   nTamanho    := aLayOut[nI,5]
			   cCampoGrava := AllTrim( aLayOut[nI,6] )
               cConteudo   := AllTrim( SubString(aArquivoTexto[nPos,1],nPosInicial,nTamanho ) )	
               cDescricao  := cCampoGrava	
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Pega a descricao e o TipReg														Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
               While At(',',cDescricao) <> 0
	              cDescricao := SubString(cDescricao,( At(',',cDescricao)+1) ,Len(cDescricao) )
	              If Empty(cTipRegLay)
		             cTipRegLay := SubString(cDescricao,2,At(',',cDescricao)-2) //retira tb o "T" do campo
		          EndIf    
	           EndDo                                                                        
		       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Adiciona o conteudo tratado na matriz 											Ё
			   //Ё TipReg a ser tratado 															Ё
			   //Ё Conteudo que neste caso e o total de cada tipo                                   Ё
			   //Ё Descricao que vai ser exibida no browse de critica                               Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	           aadd(aCheckLin, {cTipRegLay , cConteudo , cDescricao } )
	        EndIf
	    Next
    	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё VerIfica se tem um campo para tratamento de erro										Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    nPosl := aScan(aLayOut,{|x| SubString(AllTrim( x[6] ),5,Len(x[1]) ) == 'ERRO' } )
    	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pega o conteudo na matriz layout na posicao encontrada									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If nPosl <> 0  
	       nPosInicial := Val( aLayOut[nPosl,4] )
		   nTamanho    := aLayOut[nPosl,5]
		   cCampoGrava := AllTrim( aLayOut[nPosl,6] )
	    EndIf
       	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checa os totais de acordo com o Layout e o conteudo do arquivo							Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    For nI := 1 to Len(aCheckLin)
	        cTipRegLay := AllTrim( aCheckLin[nI,1] )
	        nCont 	   := 0
	       	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё A cada linha do arquivo que esta numa matriz ele vai checando os valores			Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        For nJ := 1 to Len(aArquivoTexto)
		        cTipReg := SubString(AllTrim( aArquivoTexto[nJ,1] ),9,3) 
	            If cTipRegLay == cTipReg
	               ++nCont        
	            Else   
			       //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Para tipos como INC,ALT,REC.... 												Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If nPosl <> 0  
					   cConteudo := AllTrim( SubString(aArquivoTexto[nJ,1],nPosInicial,nTamanho ) )	
					   If !Empty( ErroPtu( cConteudo,cTipRegLay ) )
					      ++nCont
			           EndIf    
		           EndIf    
	            EndIf   
	        Next
	       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se For dIferente vai colocar na matriz para ser mostrado							Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        If nCont <> Val(aCheckLin[nI,2])
	           aadd(aRet, { aCheckLin[nI,3], cTipRegLay ,StrZero( nCont,Len(aCheckLin[nI,2]) ), AllTrim( aCheckLin[nI,2] ) } )
	        EndIf
	    Next
	Else    
       AaDd(aRet, { 'Falta o Rodape', '' ,'', '' } )
   	EndIf    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifico se nЦo houveram criticas para o Layout A200 e altero o status para importado
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If SubStr(aCheckLin[1][1],1,1) == '2' .AND. Len(aRet) == 0
		nBtnBrw := 2
	EndIf
Return aRet
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁErroPtu	╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGuarda a tabela de erros e procura o determinado			  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function ErroPtu(cErro,cTipo)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local   nPos	:= 0
    Local   cRet  	:= ""	
    Default cTipo 	:= ""	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipo 000 nao procuro a primeira coluca nomente o erro 										Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cTipo) .or. cTipo == '000'
	   nPos := aScan(aErro,{|x| x[2] == cErro  } )
	Else   
	   nPos := aScan(aErro,{|x| x[1] == cTipo .and. x[2] == cErro  } )
	EndIf                
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Tipo 000 e encontrado retorno qual o tipo dIferente disso o erro e a descricao para exibir  Ё
	//Ё no browse																					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If nPos <> 0 
       If cTipo == '000'
          cRet := aErro[nPos,1]
       Else   
          cRet := aErro[nPos,2]+' - '+aErro[nPos,3]
       EndIf   
    EndIf

Return cRet
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100MonLin╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta a linha para exibir no browse e os dados			  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100MonLin( aArqTexto , aLayout  )                   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local cTipReg     	:=""
	Local cTipRegLin	:=""
	Local cRegra		:=""
	Local cCampoGrava	:=""                           
	Local cConteudo		:=""
	Local cAlias       	:=""                                                  
	Local nPosInicial   := 0
	Local nTamanho		:= 0
	Local nI			:= 0
	Local nJ    		:= 0  
	LOCAL nFor			:= 0
	Local nY,nx			:= 0
	Local nPos			:= 0
	Local lMonLinha     
   	Local nCM 		    := 0
	Local nCont			:= 0
	Local aRet 	 		:= {}
	Local aGrava		:= {}
	Local aGravaOld		:= {}
	Local nLinha 		:= 1
	Local nTRNovo		:= 0	 
	Local nTRAnte		:= 0
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quantas linhas tem no Layout																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI:=1 to Len(aLayout)
	   If SubsTring(AllTrim( aLayOut[nI,6] ),1,1)  == 'S'
          ++nCont
       EndIf   
    Next
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria matriz com as linhas e colunas 														Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    aRet := Array( Len(aArqTexto)-2,( nCont+1 ) )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Le as linhas do arquivo para preencher a matriaz com as linhas e seus dados					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	For nI := 1 to Len(aArqTexto) 
   		nFor++
		MsProcTxt('Montando Registro........: '+StrZero(nFor,5))
		ProcessMessage()
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para checar se o tiporeg mudou															Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  		cTipRegLin 	:= SubString(AllTrim(aArqTexto[nI,1]),9,3)             
 	    nTRNovo 	:= Val( SubString( AllTrim( aArqTexto[nI,1] ) ,9,3 ) )
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao foi a ultima linha do arquivo													Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	    lMonLinha 	:= .T.                     
 	    If nI <> Len(aArqTexto)
	   	    lMonLinha 	:= .F.                                             
	   	    For nX := 1 to Len(aLayOut)
	   	        If nTRNovo == Val(SubsTring(AllTrim(aLayOut[nX,1]),2,4)) 
	         	   If SubsTring(AllTrim( aLayOut[nX,6] ),1,1) == 'S' // Para mostrar
	   	              lMonLinha :=  .T.
	   	           EndIf               
	   	        EndIf   
	  	    Next  
	  	EndIf                 
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checar se o tiporeg mudou e nao e a ultima linha										Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	    If (nTRNovo <= nTRAnte  .or.  nI == Len(aArqTexto) ) .and. lMonLinha
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Se tiver conteudo na matriz agravaold vai inserir os itens que tem em uma e nao na	Ё
		   //Ё outra "agrava"																		Ё
		   //Ё Isso e para o caso de o arquivo texto ter uma matricula com varios itens			    Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	       If Len(aGravaOld) > 0 
   	          For nY := 1 to Len(aGravaOld)
	   	          nPos := aScan(aGrava ,{|x| x[2] == aGravaOld[nY,2] } )
	   	          If nPos == 0
			      	 aadd( aGrava , { aGravaOld[nY,1] , aGravaOld[nY,2] , aGravaOld[nY,3], aGravaOld[nY,4] } )
	   	          EndIf  
	   	      Next    
   	       EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Coloca na ultima posicao da linha a matriz com os dados para gravacao				Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   aRet[nLinha,Len(aRet[nLinha])] := aGrava 
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Se nao For a ultima linha do arquivo	(monta a proxima linha com os dados da anterior)Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If nI <> Len(aArqTexto)
			   ++nLinha
			   For nY := 1 to Len( aRet[nLinha] ) 
			   	   aRet[nLinha,nY] := aRet[(nLinha-1),nY]
			   Next
			   aGravaOld := aClone(aGrava) 
			   aGrava := {}                                        
			EndIf   
	   	EndIf   
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao For a ultima linha do arquivo (monta linha com os dados a serem mostrados		Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   	If nI <> Len(aArqTexto)
	        nCM := 0
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Vai ler todo o layout para montar a matriz com os dados e conteudo a ser mostrado	Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   	For nJ := 1 to Len(aLayOut) 
		   	    nA		 	:= 0
		   	    cTipReg     := SubsTring(AllTrim(aLayOut[nJ,1]),2,4) 
			    nPosInicial := Val( aLayOut[nJ,4] )
				nTamanho    := aLayOut[nJ,5]
				cRegra 		:= AllTrim( aLayOut[nJ,3] )
				cCampoGrava	:= SubString(AllTrim( aLayOut[nJ,6] ),5,Len(AllTrim( aLayOut[nJ,6] )))+','
				cOpcao		:= SubString(AllTrim( aLayOut[nJ,6] ),1,3)
				cAlias		:=  AllTrim( aLayOut[nJ,7] )
	   	        cConteudo 	:= SubsTring(aArqTexto[nI,1],nPosInicial,nTamanho)
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Indica se vai ser Mostrado														Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  	If SubsTring(cOpcao,1,1) == 'S' 
				   ++nCM
				EndIf   
		   	    If cTipRegLin == cTipReg                                                           
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Primeira opcao e checa se vai mostras/gravar/aplicar regra					Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   	       If SubsTring(cOpcao,1,1) == 'S' .and. SubsTring(cOpcao,2,1) == 'N' .and. SubsTring(cOpcao,3,1) == 'S'  //aplica regra N para gravar  e S para regra
		   	           nA := 0                        
					   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   //Ё Carrega a matriz de vai exibir checa tb a quantidade de campos			Ё
					   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					   While At(',',cCampoGrava) <> 0
						   cCampoNew   := Substring(cCampoGrava,1,( At(',',cCampoGrava)-1 ))
						   cCampoGrava := AllTrim(Substring(cCampoGrava,(At(',',cCampoGrava)+1),Len(cCampoGrava)))
						   If !Empty(cCampoGrava) .or. nA > 0
						      ++nA                        
						   EndIf                          
						   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						   //Ё Carrega a matriz checando o tipo de dados e aplicando a regra		Ё
						   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	  					   aRet[nLinha,nCM] := P100ChkTip(cAlias,cCampoNew,( Iif(!Empty(cConteudo),P100AplReg(nA,cRegra,cConteudo),cConteudo) ) )
					   EndDo
				   Else 
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Checa se e para Exibir													Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	  		   	      If SubsTring(cOpcao,1,1) == 'S' 
	 	  		   	     aRet[nLinha,nCM] := cConteudo
                      EndIf
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Checa se e para Gravar													Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	  		   	      If SubsTring(cOpcao,2,1) == 'S' 
					     aadd( aGrava , { cRegra , cOpcao+','+cCampoGrava , cConteudo , cAlias  } )
					  EndIf   
				   EndIf	   
				EndIf	                        
		   	Next       
		    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Guarda o tipo anterior 																Ё
		    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   	nTRAnte := nTRNovo
		EndIf   	
	Next                              
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Retira as linhas que em branco da matriz													Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nI := Len(aRet) to 1 Step -1       
	    If aRet[nI,Len(aRet[nI])] == Nil
  	 	   adel( aRet , nI )
	 	   asize(aRet,Len(aRet)-1)	
  	 	EndIf   
	Next           

Return(aRet)    
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100AplReg╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPara aplicar regras	se a funcao existir					  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100AplReg(nA,cRegra,cConteudo)

   If FindFunction(AllTrim(cRegra))
      cRegra    := Substring(cRegra,1,( At('(',cRegra)) )
      cConteudo := &( cRegra+'"' + AllTrim( cConteudo ) + AllTrim( Iif( nA > 0 , Str(nA) , '' ) ) + '")' )
   EndIf
   
Return cConteudo                           
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100ChkTip╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCheca se o tipo esta consistende somente para campos que 	  ╨╠╠
╠╠╨			 Ё existem nas tabelas					  					  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100ChkTip(cAlias,cCampo,cConteudo)
 
  If !Empty(cAlias)
	   If &( cAlias+'->(FIELDPOS("'+cCampo+'"))' ) <> 0
		   Do Case
		      Case ValType(&( cAlias+'->'+cCampo ) ) == 'D'
			  	   cConteudo := StoD(cConteudo)
			  Case ValType(&( cAlias+'->'+cCampo ) ) == 'C' .and. ValType(cConteudo) == 'N' 	   
			  	   cConteudo := str(cConteudo)     
			  Case ValType(&( cAlias+'->'+cCampo ) ) == 'N'	   
			  	   cConteudo := Val(cConteudo)
		   EndCase   	   			
	   EndIf	   
  EndIf	   
  
Return cConteudo
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100MonCab╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta o cabecalho de acordo com o layout e a matriz com  	  ╨╠╠
╠╠╨			 Ёos conteudos							  					  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100MonCab( aLayout , aLinha  )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local nTp        := 0
	Local nTamanho   := 0
	Local aCabecalho := {}          
	Local nJ		 := 0    
	Local nY		 := 0
	Local ni		 := 0
	LOCAL nFor		 := 0           

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё E a matriz de layout																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI := 1 to Len(aLayout)
       	nFor++
		MsProcTxt('Montando Cabecalho.......: '+StrZero(nFor,5))
		ProcessMessage()
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se For para exibir 																		Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If SubsTring(aLayout[nI,6],1,1) = 'S'
           nY++
           nTamanho	 := 0	
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Le a matriz com as linhas para pegar o tamanho das colunas							Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   For nJ := 1 to Len(aLinha)
		       If valtype(aLinha[nJ,nY]) == "C" .And. Len(aLinha[nJ,nY]) > nTamanho
      		      nTamanho := Len(aLinha[nJ,nY])
      		      nTp 	   := Iif(Val(aLinha[nJ,nY]) == 0,1,2)
      		   EndIf   
		   Next
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё VerIfica qual tamanho e o manhor o nome do campo o tamanho no layout					Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If  aLayout[nI,5] > nTamanho .and. aLayout[nI,5] > Len( AllTrim(aLayout[nI,2]) )
			   nTamanho := aLayout[nI,5]
		   ElseIf Len( AllTrim(aLayout[nI,2]) ) > nTamanho .and. Len( AllTrim(aLayout[nI,2]) ) > aLayout[nI,5]
			   nTamanho := Len(AllTrim(aLayout[nI,2]))
		   EndIf	                
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Checa se e caracter ou numerico e cria o tamanho 									Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   nTamanho += Iif(nTp == 1,(nTamanho*1.5),( nTamanho*3.6 ) )
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Ajusta titulo																		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	   Do Case 
    	      Case AllTrim( aLayout[nI,2] ) == 'NM_EMPR_CO'
    	      	 aLayout[nI,2] := 'Razao Social'
    	      Case AllTrim( aLayout[nI,2] ) == 'DS_PLANO_O'
    	      	 aLayout[nI,2] := 'Plano'
    	      Case AllTrim( aLayout[nI,2] ) == 'ID_BENEF'
    	      	 aLayout[nI,2] := 'Matricula'
    	      Case AllTrim( aLayout[nI,2] ) == 'NM_BENEF'
    	      	 aLayout[nI,2] := 'Nome'
    	      Case AllTrim( aLayout[nI,2] ) == 'DT_EXCL_UN'
    	      	 aLayout[nI,2] := 'Dt. Exclucao'
    	      Case AllTrim( aLayout[nI,2] ) == 'DT_FIM_REP'
    	      	 aLayout[nI,2] := 'Fim Repasse'
    	      Case AllTrim( aLayout[nI,2] ) == 'CD_UNI'
    	      	 aLayout[nI,2] := 'Ope. Origem'
    	      Case AllTrim( aLayout[nI,2] ) == 'CD_MENS_ER'
    	      	 aLayout[nI,2] := 'Descricao'
    	      Case AllTrim( aLayout[nI,2] ) == 'CD_UNI_CAD'
    	      	 aLayout[nI,2] := 'Ope. Destino'
    	      Case AllTrim( aLayout[nI,2] ) == 'ID_BENEF_C'
    	      	 aLayout[nI,2] := 'Mat. Destino'
    	      Case AllTrim( aLayout[nI,2] ) == 'QT_TOTR202'
    	      	 aLayout[nI,2] := 'Tot. Benef.'
    	      Case AllTrim( aLayout[nI,2] ) == 'QT_TOT_INC'
    	      	 aLayout[nI,2] := 'Tot. Inclu.'
    	      Case AllTrim( aLayout[nI,2] ) == 'QT_TOT_EXC'
    	      	 aLayout[nI,2] := 'Tot. Exclu.'
    	      Case AllTrim( aLayout[nI,2] ) == 'QT_TOT_ALT'
    	      	 aLayout[nI,2] := 'Tot. Alte.'
    	      Case AllTrim( aLayout[nI,2] ) == 'QT_TOT_REC'
    	      	 aLayout[nI,2] := 'Tot. Recusados'
    	   End Case
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Monta a matriz																		Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	   aadd( aCabecalho , { AllTrim( aLayout[nI,2] ), "@!" ,nTamanho} )
        EndIf
    Next
    
Return(aCabecalho)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100ExibBr╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta o browse										  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100ExibBr(aCabecalho,aLinha,cCodLay,cTitulo,cOpeOri,cOpeDes,cExibMsn1)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	Local nI	       := 0
	Local oDlg    
	Local oSay                   
	Local oLista                                                      
	Local bOK           := {|| MsAguarde( {||  ProcessaOK(aLinha) } ,'Aguarde.','Importando...',.T.) }
	Local bCancel   	:= {|| ( oDlg:End(), .T.) }
	Local nOpca     	:= 0

	Private cCodInt		:= cOpeDes ///ver dinamencamente
	Private cCodEmp  	:= Space(4)
	Private cCodConVer 	:= Space(15) 
	Private cCodSubVer  := Space(12)                                             
	Private cCodPro  	:= Space(7)
	Private lcheck		:= .F.
	Default cCodLay 	:= ''           
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta a tela																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DEFINE MsDialog oDlg Title cTitulo From ndLinIni,ndColIni to ndLinFin,ndColFin  of GetWndDefault()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe legenda																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    @ 015,005  BitMap 	oBmp RESNAME 'BR_VERDE' 			 of oDlg  Size 20,20   NOBORDER When .F. Pixel
    @ 015,015  Say 		oSay PROMPT  'Aguardando ImportaГЦo' Size 070,010 of oDlg Pixel
    @ 015,095  BitMap 	oBmp RESNAME 'BR_AZUL' 	 			 of oDlg  Size 20,20   NOBORDER When .F. Pixel
    @ 015,0106 Say 		oSay PROMPT  'Registro Importado'	 Size 070,010 of oDlg Pixel
    @ 015,0170 BitMap 	oBmp RESNAME 'BR_VERMELHO' 	 		 of oDlg  Size 20,20   NOBORDER When .F. Pixel
    @ 015,0181 Say 		oSay PROMPT  'VerIficar Registro'	 Size 070,010 of oDlg Pixel
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe inFormativo																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 028,005 Say oSay Prompt cExibMsn1  Size 220,010 of oDlg Pixel COLOR CLR_HBLUE
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe Opcao de selecao empresa																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 037,005 Say oSay Prompt "Empresa" 			 Size 220,010 of oDlg Pixel 
	@ 045,005 MsGet cCodEmp				 			 Size 050,010 of oDlg Pixel F3 IIf(PlsGetVersao() >= 8,"BXZPLS","BXZ") HASBUTTON Valid P100LimCam("cCodConVer,15,cCodSubVer,12,cCodPro,7")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©                                         
	//Ё Exibe Opcao de selecao Contrato																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 037,060 Say oSay Prompt "Contrato/Versao"		 Size 220,010 of oDlg Pixel  	  
	@ 045,060 MsGet cCodConVer    					 Size 100,010 of oDlg Pixel F3 IIf(PlsGetVersao() >= 8,"B1TPLS","B1T") HASBUTTON Valid P100LimCam("cCodSubVer,12,cCodPro,7") 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe Opcao de selecao Sub-Contrato															Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 037,165 Say oSay Prompt  "Sub-Contrato/Versao" Size 220,010 of oDlg Pixel  
	@ 045,165 MsGet cCodSubVer	 					 Size 060,010 of oDlg Pixel F3 IIf(PlsGetVersao() >= 8,"B2TPLS","B2T") HASBUTTON Valid P100LimCam("cCodPro,7") 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe Opcao de selecao Produto																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 037,230  Say oSay Prompt "Produto/Versao"		 Size 220,010 of oDlg Pixel 
	@ 045,230  MsGet cCodPro  			 			 Size 050,010 of oDlg Pixel F3 IIf(PlsGetVersao() >= 8,"B3TPLS","B3T") HASBUTTON 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe o browse																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	P100BrwDin(aLinha,aCabecalho,50,283,oDlg,oLista,060,003,351,137)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ativa a tela																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Activate MsDialog oDlg on Init EVal({||EnChoiceBar(oDlg,{||EVal(bOk)},{||EVal(bCancel)},.F.)} )

Return          
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100BrwDin╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCria o browse dinamicamente							  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100BrwDin(aLinha,aCabecalho,nCheLi,nCheCo,oDlg,oLista,nPosLI,nPosCI,nPosCF,nPosLF)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local nFor		:= 0                  
	Local bBlock
	Local nI        := 0                                                        
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa se vai ter checkbox																	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lCheck := .F.
	oCheck := IW_CheckBox(nCheLi,nCheCo,"Copia/Limpa Todos","lCheck") 
	oCheck:bChange := {|| Iif(nBtnBrw == 1,P100MarLin('',aLinha,lCheck),.T.),oLista:Refresh() }
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta o TcBrowse																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oLista := TcBrowse():New( nPosLI,nPosCI,nPosCF,nPosLF,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se vai exibir colunas img e checkbox														Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	add COLUMN to oLista BitMap Data { || LoadBitMap( GetResources(), Iif(nBtnBrw == 1, "BR_VERDE" ,Iif(nBtnBrw == 2 , "BR_AZUL" , "BR_VERMELHO" ) ) ) } Title "" WIDTH 015 NOHILITE
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Carrega o cabecalho																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor := 1 to Len(aCabecalho)
	     bBlock := "{ || aLinha[oLista:nAt, "+Str(nFor,4)+"] }"
	     bBlock := &bBlock
	     oLista:AddColumn(TcColumn():New(aCabecalho[nFor,1],bBlock,aCabecalho[nFor,2],Nil,Nil,Nil,aCabecalho[nFor,3],.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	Next
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Carrega os dados																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oLista:SetArray(aLinha)   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Duploclick na linha																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    oLista:BLDBLCLICK := { || Iif(nBtnBrw == 1,P100MarLin(oLista:nAt,aLinha,lCheck),.T.) , oLista:Refresh() }

Return                             
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100LimCam╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁLimpa os campos de edicao								  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100LimCam(cCampo)

    Local cCampoNew := ""        
    Local nTamanho  := 0
    LOCAL lSeek		:= ( At("cCodPro",cCampo) == 1 )
    
    cCampo += ','
    While At(',',cCampo) <> 0
       cCampoNew  := SubString(cCampo,1,At(',',cCampo)-1)
       cCampo     := SubString(cCampo,(At(',',cCampo)+1),Len(cCampo))
       nTamanho   := SubString(cCampo,1,At(',',cCampo)-1)
       cCampo     := SubString(cCampo,(At(',',cCampo)+1),Len(cCampo))
       &cCampoNew := Space(Val(nTamanho))
    EndDo
    
    If lSeek 
        BT6->(dbSetOrder(1))
        BT6->(msSeek(xFilial("BT6")+cCodInt+cCodEmp+cCodConVer+cCodSubVer))
    Endif
    
Return(.T.)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100MarLin╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMarca ou desmarca todas ou uma linha(s)				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100MarLin(nLinha,aLinha,lCheck)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local nI		:= 0   
    Local nTamanho  := 0
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa se uma linha ou todas																	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(nLinha)
       nTamanho := Len(aLinha)
       nJ	 	:= 1
    Else    
       lCheck   := Empty(aLinha[nLinha,1])
       nJ		:= nLinha
       nTamanho := nJ
    EndIf    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Marca as linhas	uma ou todas																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI := nJ to nTamanho
       If Empty(cCodEmp)
          MsgInfo('Informe pelo menos a Empresa!')
          Return
       EndIf    
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Coloca ou retira o coteudo nas colunas que recebem Valor									Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If lCheck
		  aLinha[nI,1]  := cCodEmp
		  aLinha[nI,2]  := cCodConVer
		  aLinha[nI,3]  := cCodSubVer
		  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё VerIfica se foi inFormado o produto se nao pega do subcontrato						Ё
		  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  If !Empty(cCodPro)
		  	 aLinha[nI,4]  := cCodPro
		  Else	                                                                  
		     BT6->( DbSetOrder(1) ) //BT6_FILIAL + BT6_CODINT + BT6_CODIGO + BT6_NUMCON + BT6_VERCON + BT6_SUBCON + BT6_VERSUB + BT6_CODPRO + BT6_VERSAO
		     If BT6->( MsSeek( xFilial('BT6')+cCodInt+cCodEmp+cCodConVer+cCodSubVer ) )
		     	aLinha[nI,4] := BT6->( BT6_CODPRO+BT6_VERSAO )
		     EndIf	
		  EndIf   
	   Else 
		  aLinha[nI,1]  := ''
		  aLinha[nI,2]  := ''
		  aLinha[nI,3]  := ''
		  aLinha[nI,4]  := ''
	   EndIf	  
    Next                       

Return 
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100ProDad╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁVai montar e tratar a matriz com os dados				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100ProDad(aLinha,nI)                   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local nJ          := 0   
    Local nA          := 0
    Local cCampoGrava := ""
    Local cRegra      := ""
    Local cAlias      := ""
    Local cOpcao      := ""
    Local cConteudo   := ""
    Local aDados 	  := {}                                       
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa na matriz alinha a matriz dentro dela com os dados sem tratamento						Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nJ := 1 to Len( aLinha[nI][Len(aLinha[nI])] )
	   cAlias 	   := aLinha[nI][Len(aLinha[nI]),nJ,4]	 //Alias
	   cCampoGrava := SubString(AllTrim( aLinha[nI][Len(aLinha[nI]),nJ,2] ),5,Len(AllTrim( aLinha[nI][Len(aLinha[nI]),nJ,2] )))
	   cOpcao	   := SubString(AllTrim( aLinha[nI][Len(aLinha[nI]),nJ,2] ),1,3)
       nA 		   := 0                        
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё VerIfica os campos pega o conteudo e aplica regra										Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   While At(',',cCampoGrava) <> 0 
		   cRegra      := aLinha[nI][Len(aLinha[nI]),nJ,1] 	 //regra
 	       cConteudo   := aLinha[nI][Len(aLinha[nI]),nJ,3] 	 
		   cCampoNew   := Substring(cCampoGrava,1,( At(',',cCampoGrava)-1 ))
		   cCampoGrava := AllTrim(Substring(cCampoGrava,(At(',',cCampoGrava)+1),Len(cCampoGrava)))
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё a necessidade de colocar um marcador no conteudo para tratamento da regra			Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If !Empty(cCampoGrava) .or. nA > 0
		      ++nA                        
		   EndIf                                                                        
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Checa se e para pegar o conteudo do browse (entrada de dados)						Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	       If SubString(cRegra,1,1) == '#'
     	      cConteudo := aLinha[nI,Val(SubString(cRegra,2,1))]
    	      cRegra    := SubString(cRegra,3,Len( cRegra ) )
     	   EndIf   
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Se vai aplicar a regra																Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	       If SubsTring(cOpcao,3,1) == 'S' 
   	          cConteudo := P100ChkTip(cAlias,cCampoNew,( Iif(!Empty(cConteudo),P100AplReg( nA,cRegra,cConteudo ),cConteudo) ) ) 
   	          
 	          Do Case 
				Case cCampoNew == 'CODEMPRESAORI'
				   cConteudo := SubStr(cConteudo,1,4)
				Case cCampoNew == 'MATRICULAORI'   	
				   cConteudo := SubStr(cConteudo,5,6)
				Case cCampoNew == 'TIPREGORI'   
				   cConteudo := SubStr(cConteudo,11,2)
				Case cCampoNew == 'DIGITOORI'   	
				   cConteudo := SubStr(cConteudo,13,1)
		      EndCase	   
 	       EndIf                                                                        
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё alimenta a matriz 																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 		   aadd(aDados , { cAlias , cCampoNew , ( P100ChkTip( cAlias,cCampoNew,cConteudo ) ) } )
	   EndDo            
    Next      
    
Return aDados                 
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100VlrCam╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁPegar o Valor do determinado campo na matriz de dados  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100VlrCam(cCampo,aMatriz)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local nPos  := 0
	Local uRet  := "F"                                                         
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё verIfica se o campo existe na matriz de dados												Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPos := aScan(aMatriz,{|x| Upper( AllTrim( x[2] ) ) == Upper( AllTrim( cCampo ) ) } )
	If nPos # 0
	   uRet := aMatriz[nPos,3]
	Else                                                          
	   MsgInfo('Campo "' + cCampo + '" nao encontrado no LAYOUT' )
	   Return
	EndIf              
	
Return uRet                          
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100Regist╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta a matriz para gravar os dados					  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100Regist(aLinha)                   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   Local lGravaFamilia
   Local lIncAlt	
   Local nI            	:= 0
   Local nJ            	:= 0
   Local nPos          	:= 0
   Local nDias         	:= 0
   Local lMontaNova    	:= .T.
   LOCAL dValid         := CtoD("")
   LOCAL cDatCar		:= ""                   
   Private cMatOri     	:= ""
   Private cCodOpeOri	:= ""
   Private cCodEmpOri	:= ""
   Private cCodMatOri	:= ""
   Private cCodTiROri   := ""                                
   Private cCodDigOri	:= ""
   Private cTipoEnv		:= ""
   Private cDatInic		:= ""
   Private cDatFim		:= ""
   Private cCodMat	 	:= ""	 
   Private cDigito		:= ""
   Private cCodOpeNew	:= ""
   Private cCodEmpNew	:= ""
   Private cCodConNew	:= ""
   Private cVerConNew	:= ""
   Private cCodSuCNew	:= ""
   Private cVerSubNew   := ""     
   Private cForPag		:= ""
   Private cProdutNew	:= ""
   Private cVerProNew	:= ""
   Private aBA1         := {}
   Private aBA3         := {}
   Private aBFO			:= {}  
   Private aBJK 		:= {}        
   Private aBBU 		:= {}        
   Private aDados		:= {}
   Private cAcao		:= ''
   Private nAcao 		:= 0 
   Private cMatNew	    := "0000000000000"
   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Checa se tem linha sem marcacao para importacao												Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   For nI := 1 to Len(aLinha)
       If Empty(aLinha[nI,1]) .or. nBtnBrw <> 1
          Return(.F.)
       EndIf 
   Next                                      
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento da matriz de dados aplica as regras no conteudo							   		Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   aDados := P100ProDad(aLinha,1)
   BQC->(DBSetOrder(1)) //Sub-Contrato
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Tratamento da matriz aLinha para gravacao dos dados											Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   For nI := 1 to Len(aLinha)
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Checa se pode montar as matrizes	(se o usuario nao se repete no browse)		  	   		Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	   If lMontaNova
		   MsProcTxt('Validando e Importando...: '+StrZero(nI,5))
		   ProcessMessage()
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pega Valores da matraiz adados														Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   cCodOpeOri	:= P100VlrCam('OPERADORAORIGEM',aDados)	
		   cCodEmpOri	:= P100VlrCam('CODEMPRESAORI',aDados)
		   cCodMatOri := P100VlrCam('MATRICULAORI',aDados)
		   cCodTiROri	:= P100VlrCam('TIPREGORI',aDados)
		   cCodDigOri	:= P100VlrCam('DIGITOORI',aDados)
		   cTipoEnv	:= P100VlrCam('TIPOENV',aDados)
		   cDatInic	:= P100VlrCam('DTINICIO',aDados)
		   cDatFim		:= P100VlrCam('DTFIM',aDados)
		   cCodOpeNew	:= P100VlrCam('BA1_OPEDES',aDados)	
		   cCodEmpNew	:= P100VlrCam('BA1_CODEMP',aDados)	
		   cCodConNew	:= P100VlrCam('BA1_CONEMP',aDados)	
		   cVerConNew	:= P100VlrCam('BA1_VERCON',aDados)	
		   cCodSuCNew	:= P100VlrCam('BA1_SUBCON',aDados)	
		   cVerSubNew := P100VlrCam('BA1_VERSUB',aDados)	
		   cProdutNew	:= P100VlrCam('BA1_CODPLA',aDados)
		   cVerProNew := P100VlrCam('BA1_VERSAO',aDados)
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Monta a matricula original															Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	       cMatOri := cCodOpeOri+cCodEmpOri+cCodMatOri+cCodTiROri+cCodDigOri
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Checagem do produto																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If Empty( cProdutNew )
 			  cAcao := '3209REC' //InclusЦo ou alteraГЦo de BeneficiАrio com Plano e/ou Empresa invАlido
		   EndIf
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Checagem se o registro foi recusado													Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If AllTrim(SubString(cAcao,5,3)) <> 'REC'
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Variavel para controle de inclusao e alteracao	.F. para inclusao				Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   lIncAlt := .F.
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Se o usuario existir e for o mesmo contrato, subcontrato e produto e alteracao   Ё
			   //Ё caso contrario inclusao															Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   BA1->( DbSetOrder(5) ) //BA1_FILIAL + BA1_MATANT + BA1_TIPANT
			   If BA1->( MsSeek( xFilial("BA1")+cMatOri ) )  
			      While alltrim(xFilial("BA1")+cMatOri) == alltrim(xFilial("BA1")+BA1->BA1_MATANT)
			           If !Empty(BA1->(BA1_ARQEDI))
						  lIncAlt := .T.        
						  Exit
					   EndIf	   
					   BA1->(DbSkip()) 	      		 
			      EndDo                
			   EndIf
			   If lIncAlt   
			      If BA1->BA1_ARQEDI <> cNomArq  
					  cAcao := '3202ALT' //BeneficiАrio alterado
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё VerIfica se e uma exclusao (bloqueado)									Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			          If Empty( P100VlrCam('DATAEXCLUSAO',aDados) )
						  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						  //Ё VerIfica o motivo do bloqueio											Ё
						  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			             If BA1->BA1_MOTBLO <> cTpBloImp 
						    cAcao := '3207ALT' //BeneficiАrio reativado
				         EndIf
			          Else
						 //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						 //Ё Checa se pode excluir (bloquear) o usuario								Ё
						 //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			             If BA1->BA1_MOTBLO == cTpBloImp .or. Empty(BA1->(BA1_DATBLO))
						    cAcao := '3203EXC' //BeneficiАrio excluМdo           								     
						 Else
						 	cAcao := '3210REC' //AlteraГЦo de dados cadastrais nЦo permitidos    
					     EndIf		     
			          EndIf
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Se foi transferido de plano												Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					  If BA1->(BA1_CODPLA) <> cProdutNew
					     cAcao := '3204TPL' //BeneficiАrio transferido de plano
			          EndIf
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё Seta para fazer alteracao													Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			          nAcao := 1
			      Else 
				      cAcao := '3213REC' //InclusЦo de beneficiАrio jА existente
				  EndIf
			   Else	
				  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Checa se usuario veio bloqueado para inclusao									Ё
				  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			      If !Empty( P100VlrCam('DATAEXCLUSAO',aDados) )
			     	  cAcao := '3211REC' //AlteraГЦo ou  exclusЦo de beneficiАrio nЦo existente 
				  EndIf	 
				  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				  //Ё Se nao For REC seta para inclusao												Ё
				  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  	      If AllTrim(SubString(cAcao,5,3)) <> 'REC'  
		  	         nAcao := 2
				     cAcao := '3201INC' //BeneficiАrio incluso
		          EndIf
			   EndIf                                
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Checa se esta recusado ate o momento												Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   If AllTrim(SubString(cAcao,5,3)) <> 'REC'
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Verifica se a familia existe													Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   BA3->( DbSetOrder(4) ) //BA3_FILIAL + BA3_MATANT
				   If !BA3->( MsSeek( xFilial("BA3")+cCodOpeOri+cCodEmpOri+cCodMatOri ) )
				      lGravaFamilia := .T.
					  cCodMat 	    := PLPROXMAT(cCodOpeNew,cCodEmpNew)
				   Else 
				      lGravaFamilia := .F.
					  cCodMat 	 	:= BA3->BA3_MATRIC
				   EndIf
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Cria o digito da nova matricula 												Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   cDigito := Modulo11( cCodOpeNew+cCodEmpNew+cCodMat+cCodTiROri )
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Nova matricula			    												Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   cMatNew := cCodOpeNew+cCodEmpNew+cCodMat+cCodTiROri+cDigito                               
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Set o indice do BT9 (Forma de cobranca do subcontrato) 						Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   BT9->( DbSetOrder(1) ) //BT9_FILIAL + BT9_CODIGO + BT9_NUMCON + BT9_VERCON + BT9_SUBCON + BT9_VERSUB + BT9_CODPRO + BT9_VERSAO + BT9_CODFor
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Prepara para inclusao da Forma de cobranca do subcontrato na familia			Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If BT9->( MsSeek(xFilial('BA3')+cCodOpeNew+cCodEmpNew+cCodConNew+cVerConNew+cCodSuCNew+cVerSubNew ) )
					   While !BT9->(Eof()) .and. BT9->(BT9_FILIAL+BT9_CODIGO+BT9_NUMCON+BT9_VERCON+BT9_SUBCON+BT9_VERSUB) ==;
					   							  (xFilial('BA3')+cCodOpeNew+cCodEmpNew+cCodConNew+cVerConNew+cCodSuCNew+cVerSubNew)
						   aadd(aBJK, { "BJK","BJK_FILIAL",BT9->BT9_FILIAL } )
						   aadd(aBJK, { "BJK","BJK_CODOPE",substring(BT9->BT9_CODIGO,1,4) } ) 
						   aadd(aBJK, { "BJK","BJK_CODEMP",substring(BT9->BT9_CODIGO,5,4) } )
						   aadd(aBJK, { "BJK","BJK_MATRIC",cCodMat } )
						   aadd(aBJK, { "BJK","BJK_CODFor",BT9->BT9_CODFor } ) 
						   aadd(aBJK, { "BJK","BJK_AUTOMA",BT9->BT9_AUTOMA } ) 
						   aadd(aBJK, { "BJK","FIM","" } )
						   cForPag := BT9->(BT9_CODFor)
						   BT9->( DbSkip() )
				   	   EndDo
				   EndIf	   
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Set o indice do BTN (Faixa etaria subcontrato)								Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   BTN->( DbSetOrder(3) ) //BTN_FILIAL + BTN_CODIGO + BTN_NUMCON + BTN_VERCON + BTN_SUBCON + BTN_VERSUB + BTN_CODPRO + BTN_VERPRO + BTN_CODFor + BTN_CODFAI
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //ЁPrepara para inclusao de toda a faixa etaria do subcontrato para a familia	Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If BTN->( MsSeek(xFilial('BA3')+cCodOpeNew+cCodEmpNew+cCodConNew+cVerConNew+cCodSuCNew+cVerSubNew) ) 
					   While !BTN->(Eof()) .and. (xFilial('BA3')+cCodOpeNew+cCodEmpNew+cCodConNew+cVerConNew+cCodSuCNew+cVerSubNew) ==;
					  						     BTN->(BTN_FILIAL+BTN_CODIGO+BTN_NUMCON+BTN_VERCON+BTN_SUBCON+BTN_VERSUB)
						   aadd(aBBU, { "BBU","BBU_FILIAL",BTN->BTN_FILIAL } )
						   aadd(aBBU, { "BBU","BBU_CODOPE",substring(BTN->BTN_CODIGO,1,4) } )
						   aadd(aBBU, { "BBU","BBU_CODEMP",substring(BTN->BTN_CODIGO,5,4) } ) 
						   aadd(aBBU, { "BBU","BBU_MATRIC",cCodMat } )
						   aadd(aBBU, { "BBU","BBU_CODFor",BTN->BTN_CODFor } )
						   aadd(aBBU, { "BBU","BBU_CODFAI",BTN->BTN_CODFAI } )
						   aadd(aBBU, { "BBU","BBU_TABVLD",BTN->BTN_TABVLD } )
						   aadd(aBBU, { "BBU","BBU_TIPUSR",BTN->BTN_TIPUSR } )
						   aadd(aBBU, { "BBU","BBU_GRAUPA",BTN->BTN_GRAUPA } )
						   aadd(aBBU, { "BBU","BBU_SEXO  ",BTN->BTN_SEXO } )
						   aadd(aBBU, { "BBU","BBU_IDAINI",BTN->BTN_IDAINI } )
						   aadd(aBBU, { "BBU","BBU_IDAFIN",BTN->BTN_IDAFIN } )
						   aadd(aBBU, { "BBU","BBU_ValFAI",BTN->BTN_ValFAI } )
						   aadd(aBBU, { "BBU","BBU_FAIfAM",BTN->BTN_FAIfAM } )
						   aadd(aBBU, { "BBU","BBU_QTDMIN",BTN->BTN_QTDMIN } )
						   aadd(aBBU, { "BBU","BBU_QTDMAX",BTN->BTN_QTDMAX } )
						   aadd(aBBU, { "BBU","BBU_REJAPL",BTN->BTN_REJAPL } )
						   aadd(aBBU, { "BBU","BBU_AUTOMA",BTN->BTN_AUTOMA } )
						   aadd(aBBU, { "BBU","BBU_PERREJ",BTN->BTN_PERREJ } )
						   aadd(aBBU, { "BBU","BBU_ANOMES",BTN->BTN_ANOMES } )
						   aadd(aBBU, { "BBU","BBU_VLRANT",BTN->BTN_VLRANT } )
						   aadd(aBBU, { "BBU","FIM","" } )
						   BTN->( DbSkip() )
				   	   EndDo
				   EndIf	                    
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Pega validade do subcontrato													Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If ! BQC->(MsSeek(xFilial("BQC")+cCodOpeNew+cCodEmpNew+cCodConNew+cVerConNew+cCodSuCNew+cVerSubNew))
					     dValid := BQC->BQC_VALID
				   EndIf
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Montagem da matriz aBA3 (familia)							   				Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   aadd(aBA3, { "BA3","BA3_FILIAL",xFilial("BA3") } )
				   aadd(aBA3, { "BA3","BA3_VALID",dValid } )
				   aadd(aBA3, { "BA3","BA3_MATRIC",cCodMat } )
  				   aadd(aBA3, { "BA3","BA3_CODPLA",cProdutNew } )
				   aadd(aBA3, { "BA3","BA3_VERSAO",cVerProNew } )
				   aadd(aBA3, { "BA3","BA3_CODINT",cCodOpeNew } )
				   aadd(aBA3, { "BA3","BA3_CODEMP",cCodEmpNew } )
				   aadd(aBA3, { "BA3","BA3_CONEMP",cCodConNew } )
				   aadd(aBA3, { "BA3","BA3_VERCON",cVerConNew } )
				   aadd(aBA3, { "BA3","BA3_SUBCON",cCodSuCNew } )
				   aadd(aBA3, { "BA3","BA3_VERSUB",cVerSubNew } )
				   aadd(aBA3, { "BA3","BA3_ROTINA","PLSPORFAI" } )
				   aadd(aBA3, { "BA3","BA3_MATANT",cCodOpeOri+cCodEmpOri+cCodMatOri+cCodTiROri+cCodDigOri } )
				   aadd(aBA3, { "BA3","BA3_HORACN",StrTran(SubStr(Time(),1,5),":","") } )
				   aadd(aBA3, { "BA3","BA3_COBNIV","0" } )
				   aadd(aBA3, { "BA3","BA3_VENCTO",0 } )
				   aadd(aBA3, { "BA3","BA3_DATBAS",P100VlrCam('BA1_DATINC',aDados) } )
				   aadd(aBA3, { "BA3","BA3_TIPOUS","2" } )
				   aadd(aBA3, { "BA3","BA3_FORPAG",cForPag } )
				   aadd(aBA3, { "BA3","BA3_DATCON",dDataBase } )
				   aadd(aBA3, { "BA3","BA3_HORCON",StrTran(SubStr(Time(),1,5),":","") } )
				   aadd(aBA3, { "BA3","FIM","" } )
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Carrega grau de parentesco													Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   For nJ := 1 to Len(aDados)
				      If aDados[nJ,1] == 'BA1'
				          If  aDados[nJ,2] == "BA1_GRAUPA"
                              cSexo := P100VlrCam('BA1_SEXO',aDados)
                              nPos  := aScan(aGrauPa,{|x| x[2] == aDados[nJ,3] .and. x[3] == cSexo})
                              If  nPos  == 0
                                  nPos  := aScan(aGrauPa,{|x| x[2] == aDados[nJ,3] .and. x[3] == "A"}) //ambos os sexos
                              Endif
                              If nPos > 0
                                  aDados[nJ,3] 	:= aGrauPa[nPos,1]
                              Else
                                  P100CriErr(aDados[nJ,3],'Nao foi possivel identificar o Grau de Parentesco - Matricula no Arquivo ['+cMatOri+']')
                              Endif
                          Endif
					      AaDd(aBA1,aDados[nJ] )
					  EndIf    
				   Next       
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Montagem da matriz aBA1 (USUARIO)							   				Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   aadd(aBA1, { "BA1","BA1_CODINT",cCodOpeNew } )
				   aadd(aBA1, { "BA1","BA1_DIGITO",cDigito } )                                                
			       aadd(aBA1, { "BA1","BA1_MATRIC",cCodMat } )
				   aadd(aBA1, { "BA1","BA1_MATANT",cMatOri } )
				   aadd(aBA1, { "BA1","BA1_FILIAL",xFilial("BA1") } )
				   aadd(aBA1, { "BA1","BA1_OPEORI",cCodOpeOri } )
				   aadd(aBA1, { "BA1","BA1_OPEDES",cCodOpeNew } )
				   aadd(aBA1, { "BA1","BA1_OPERES",cCodOpeOri } )
				   aadd(aBA1, { "BA1","BA1_TIPREG",cCodTiROri } )
				   aadd(aBA1, { "BA1","BA1_TIPUSU",Iif(cCodTiROri=='00',SuperGetMv("MV_PLCDTIT"),SuperGetMv("MV_PLCDDEP", .F., "D") ) } )
				   aadd(aBA1, { "BA1","BA1_IMAGE","ENABLE" } )
				   If BA1->( FieldPos("BA1_ENDCLI") ) > 0
	   				   If  aScan(aBA1,{|x|x[1]=="BA1_ENDCLI"}) == 0
						   aadd(aBA1, { "BA1","BA1_ENDCLI","0" } )
	                   Endif
	               EndIf    
				   aadd(aBA1, { "BA1","BA1_MATEMP","" } )
				   aadd(aBA1, { "BA1","BA1_CBTXAD","1" } )
				   aadd(aBA1, { "BA1","BA1_LOCATE","2" } )
				   aadd(aBA1, { "BA1","BA1_LOCCOB","1" } )
				   aadd(aBA1, { "BA1","BA1_LOCEMI","2" } )
				   aadd(aBA1, { "BA1","BA1_LOCANS","1" } )   			   	   
				   aadd(aBA1, { "BA1","BA1_INFSIB","0" } )   			   	   
				   aadd(aBA1, { "BA1","BA1_INFANS","0" } )   			   	   
				   aadd(aBA1, { "BA1","BA1_LOCSIB","0" } )   			   	                                        

				   If aScan( aDados,{|x| x[2] == 'BA1_DATCAR' } ) > 0
				   	   cDatCar := P100VlrCam('BA1_DATCAR',aDados)
				   EndIf	   
				   
				   If !Empty(cDatCar)
					   aadd(aBA1, { "BA1","BA1_DATCAR",cDatCar } )
				   EndIf	   
				   aadd(aBA1, { "BA1","BA1_ARQEDI",cNomArq } )
				   If  aScan(aBA1,{|x|x[1]=="BA1_MAE"}) == 0
				       aadd(aBA1, { "BA1","BA1_MAE","." } )
				   Endif
				   If  aScan(aBA1,{|x|x[1]=="BA1_DATCAR"}) == 0
				       aadd(aBA1, { "BA1","BA1_DATCAR",P100VlrCam('BA1_DATINC',aDados) } )
				   Endif
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё VerIfica se e uma exclusao (bloqueio)								 		Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		           If Empty( P100VlrCam('DATAEXCLUSAO',aDados) ) 
				   	  aadd(aBA1, { "BA1","BA1_MOTBLO",cTpBloImp } )                                                     
					  aadd(aBA1, { "BA1","BA1_DATBLO",cDtBloImp } )
				   Else	 
					  aadd(aBA1, { "BA1","BA1_DATBLO",stod(P100VlrCam('DATAEXCLUSAO',aDados)) } )
					  aadd(aBA1, { "BA1","BA1_MOTBLO",cTpBloUsu } )
				   EndIf    
				   aadd(aBA1, { "BA1","FIM","" } )					   
			   EndIf	   
		   EndIf	   
	   EndIf
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Este ponto esta Fora do If no caso do usuario se repetir, (carencia ser mostrada no 		Ё
	   //Ё browse) com isso nao precisando zerar a matriz aBFO										Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If AllTrim(SubString(cAcao,5,3)) <> 'REC'
		   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Inclui as carencias																	Ё
		   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   For nJ := 1 to Len(aDados)
		      If aDados[nJ,1] == 'BFO' .and. aDados[nJ,2] == 'BFO_CLACAR' .and. !Empty( aDados[nJ,3] )
			       nDias := P100VlrCam('BFO_DATCAR',aDados) - P100VlrCam('BA1_DATINC',aDados)
			       If nDias < 0 
			          nDias := 0
			       EndIf                           
                   nPos := aScan( aBFO,{|x| x[2] == 'BFO_CLACAR' .and. x[3] == P100VlrCam('BFO_CLACAR',aDados) } )
			       If nPos == 0
					   aadd(aBFO, { "BFO","BFO_FILIAL",xFilial("BFO") } )
					   aadd(aBFO, { "BFO","BFO_CODINT",cCodOpeNew } )
					   aadd(aBFO, { "BFO","BFO_CODEMP",cCodEmpNew } )
					   aadd(aBFO, { "BFO","BFO_TIPREG",cCodTiROri } )
					   aadd(aBFO, { "BFO","BFO_MATRIC",cCodMat } )
					   aadd(aBFO, { "BFO","BFO_UNICAR",'2' } )  
					   aadd(aBFO, { "BFO","BFO_CARENC",nDias } )
					   aadd(aBFO, { "BFO","BFO_CLACAR",P100VlrCam('BFO_CLACAR',aDados) } )
					   aadd(aBFO, { "BFO","BFO_DATCAR",cDatCar } )
					   aadd(aBFO, { "BFO","FIM","" } )
				   Else
				   	   If aBFO[(nPos+1),3] < P100VlrCam('BFO_DATCAR',aDados)
				   	      aBFO[(nPos+1),3] := P100VlrCam('BFO_DATCAR',aDados)
				   	   EndIf
				   EndIf
				   P100MudCam(aDados,'BFO_CLACAR')						   
				   P100MudCam(aDados,'BFO_DATCAR')						   
			  EndIf    
		   Next
	   EndIf	                 
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Checa se pode pegar a proxima linha													Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If nI <> Len(aLinha)
		  aDados := P100ProDad(aLinha,(nI+1))		   
	   EndIf 	  
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Faz a GravaГЦo do registro mais sempre estara posicionado no proximo registro		Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   lMontaNova := .F.
       If nI == Len(aLinha) .or. cMatOri <> P100VlrCam('OPERADORAORIGEM',aDados)+P100VlrCam('CODEMPRESAORI',aDados)+;
							   			     P100VlrCam('MATRICULAORI',aDados)+P100VlrCam('TIPREGORI',aDados)+;
	   			    					     P100VlrCam('DIGITOORI',aDados)
	   	  lMontaNova := .T.		    						
		  If AllTrim(SubString(cAcao,5,3)) <> 'REC'
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Inicio da transacao															Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   Begin Transaction
				   Do Case
				      //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				      //Ё VerIfica se e para alterar											Ё
				      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				      Case nAcao == 1
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Deleta os registro Carencia							 				Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    //BFO_FILIAL + BFO_CODINT + BFO_CODEMP + BFO_MATRIC + BFO_TIPREG + BFO_CLACAR
					    P100DelReg('BFO','1',(xFilial('BA1') + cCodOpeNew + cCodEmpNew + cCodMat + cCodTiROri) )						
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Altera Usuario														Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					  	P100GraMat(aBA1,".F.")     
					  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					  //Ё VerIfica se e para gravar												Ё
					  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				      Case nAcao == 2	  
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Grava Familia														Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    If lGravaFamilia 
						   P100GraMat(aBA3,".T.")
						EndIf    
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Grava Usuario														Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    P100GraMat(aBA1,".T.")                                                                   
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Checa a Vida														Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    PLSA766ANV(.T.)
					    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					    //Ё Atualiza a vida do usuario		  									Ё
					    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					    aBA1 := {}
				   	    aadd(aBA1, { "BA1","BA1_MATVID",BTS->BTS_MATVID } )
			   			aadd(aBA1, { "BA1","FIM","" } )					   
					    P100GraMat(aBA1,".F.")                                                                   
				   EndCase	             
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Grava Carrencia															Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			  	   P100GraMat(aBFO,".T.") 
				   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				   //Ё Somente quando for gravada a familia										Ё
				   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				   If lGravaFamilia 
					   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   //Ё Grava Forma de Cobranca													Ё
					   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			    	   P100GraMat(aBJK,".T.")                                       
					   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					   //Ё Grava Faixa Etaria														Ё
					   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					   P100GraMat(aBBU,".T.")                                       
				   EndIf   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Fim da transacao																Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   End Transaction	   
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Muda a cor da primeira coluna para processar									Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   	   nBtnBrw := 2  
			   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Limpa as Matrizes															Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		       aBA3 := {}
			   aBA1 := {}
			   aBFO := {}        
			   aBJK := {}        
			   aBBU := {}        
		  EndIf	                          
		  If nBtnBrw == 1
		     nBtnBrw := 3
		  EndIf       
		  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё Insere no matriz para criacao do arquivo de retorno a200					    	Ё
		  //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  P100Cri200(AllTrim(SubString(cAcao,1,4)),AllTrim(SubString(cAcao,5,3))) 			   
   		  cAcao := ''     
       EndIf                                                   
   Next                 
   
Return(.T.)
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100MudCam╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMuda nome do campo									  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100MudCam(aDados,cCampo)

     Local nPos := nPos := aScan(aDados,{|x| x[2] == cCampo })
     
     If nPos <> 0 
        aDados[nPos,2] := '#'+cCampo
     EndIf
     
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100DelReg╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁDeleta registro de uma tabela							  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100DelReg(cAlias,cOrder,cChave)   

     cOrder := AllTrim(cOrder)
     cAlias := AllTrim(cAlias)
     &( cAlias+'->( DbSetOrder( '+AllTrim(cOrder)+' ) ) ' )
     &( cAlias+'->( DbGoTop() ) ' )     
         
     While !&( cAlias+'->( Eof() ) ' ) .and. &( cAlias+'->( MsSeek("'+cChave+'" ) ) ' )
	 	&( cAlias+'->( RecLock("'+cAlias+'",.F.) ) ' )
			&( cAlias+'->( DbDelete() ) ' )
	 	&( cAlias+'->( MsUnLock() ) ' )
     EndDo

Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100GraMat╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGrava uma determinada matriz na sua tabela			  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100GraMat(aMatriz,lTipo)
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁDeclaracao de variavel																	   Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   Local nI    := 0
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Checa se tem alguma coisa na matriz															Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If Len(aMatriz) > 0
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Faz a gravacao																			Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	   &( aMatriz[1,1]+'->(RecLock("'+aMatriz[1,1]+'",'+lTipo+')) ' )	     
	   For nI := 1 to Len(aMatriz)       
			If aMatriz[nI,1] $ aMatriz[nI,2]
				If aMatriz[nI,2] <> 'FIM'
			    	&( aMatriz[nI,1]+'->'+aMatriz[nI,2] ) := aMatriz[nI,3]
			 	Else
			    	&( aMatriz[nI,1]+'->(MsUnLock())' )
		        	If nI <> Len(aMatriz)        
		   		 		&( aMatriz[nI,1]+'->(RecLock("'+aMatriz[nI,1]+'",'+lTipo+')) ' )	     
		        	EndIf
			 	EndIf   
			ElseIf aMatriz[nI,2] == 'FIM'
			    	&( aMatriz[nI,1]+'->(MsUnLock())' )
		        	If nI <> Len(aMatriz)        
		   		 		&( aMatriz[nI,1]+'->(RecLock("'+aMatriz[nI,1]+'",'+lTipo+')) ' )	     
		        	EndIf	
			EndIf
	   Next
   EndIf   
   
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100Cri200╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta a matriz com os totais e conteudo				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100Cri200(cCodErro,cTpDesc) 

   AcumulaTot(cTpDesc)
   aadd(aCritica,{ cTipoEnv, cDatInic, cDatFim, cCodEmpOri, cCodOpeNew, SubString( cMatOri,5,Len(cMatOri) ), SubString( cMatNew,5,Len(cMatNew) ), cCodErro } )

Return      
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100Gra200╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGrava o arquivo A200									  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100Gra200(nH)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local nI   := 0
    Local lRet := .F. 
    Private aCont 	:= {} 
    Private nLinha   := 0              
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Checa se a matriz tem Valor																	Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If !Empty(aCritica)
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Monta o cabecalho do arquivo													   		Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cLinStr := cValToChar(PTULN('R201')) + '201' +  aCritica[1,5] + aCritica[1,4] + DTOS(DDATABASE) + aCritica[1,1] + aCritica[1,2] + aCritica[1,3] + "06" + GETMV("MV_PLCDTGP") + Chr(13) + Chr(10)
		ChkGrava(nH,@cLinStr)
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Monta o corpo do arquivo																Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    For nI := 1 to Len(aCritica)
		    cLinStr += cValToChar(PTULN('R202')) + '202' +  aCritica[1,4] + Space(3) + aCritica[nI,6] + aCritica[nI,8] + aCritica[nI,5] + aCritica[nI,7] + Chr(13) + Chr(10)
		    AcumulaTot('202')
			ChkGrava(nH,@cLinStr)
		Next    
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Monta o rodape do arquivo																		Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    cLinStr += cValToChar(PTULN("R209")) + '209' +  StrZero(NTOT202,7) + StrZero(NTOTINC,7) + StrZero(NTOTEXC,7)+ StrZero(NTOTALT,7) + "0000000" + StrZero(NTOTREC,7) + Chr(13) + Chr(10)
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Grava a linha																			Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ChkGrava(nH,@cLinStr,.T.)
		PTUHash("", .T., nH)
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Fecha o arquivo																			Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FClose(nH)
		lRet := .T.
	EndIf	

Return lRet
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁP100CriErr╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGrava ocorrencias de erros ocorridos no sistema		  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function P100CriErr(cEntrada,cMsn)          

 	If aScan(aCritGeral,{|x| x[1] == cEntrada .and. x[2] == cMsn } ) == 0
   	   aadd(aCritGeral, { cEntrada,cMsn } ) 	  
 	EndIf   
 	
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSUIMP   ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Inicio da declaracao das funcoes do LayOut A100            ╨╠╠
╠╠╨          Ё a chamada e a mesma mais vai fazer o inverso da exportacao ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Para o LayOut A100                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/                

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAcumulaTot╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁAcumula Valores para registro A209					  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
static Function AcumulaTot(cEntrada)

	Do Case 
	   Case cEntrada == '202'
			nTot202++
	   Case cEntrada == 'INC'
			nTotInc++
	   Case cEntrada == 'ALT'
			nTotAlt++
	   Case cEntrada == 'EXC'
			nTotExc++
	   Case cEntrada == 'REC'
			nTotRec++
    EndCase	
    
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁA100Cont  ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁTrata contrato e versao									  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A100Cont(cEntrada)       

    Local cRet	:= ""
                              
    If SubString(cEntrada,Len(cEntrada),1) == '1'
       cRet := SubString(cEntrada,1,12) //Contrato
    Else 
       cRet := SubString(cEntrada,13,3)	//Versao
    EndIf     
    
Return cRet 
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁA100SCont ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁTrata Sub-contrato e versao								  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A100SCont(cEntrada)

    Local cRet  := ""
    
    Do Case
       Case SubString(cEntrada,Len(cEntrada),1) == '1'
	       cRet := SubString(cEntrada,1,9)	//SubContrato
       Case SubString(cEntrada,Len(cEntrada),1) == '2'
    	   cRet := SubString(cEntrada,10,3)	//Versao
    EndCase            
    
Return cRet 
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁA100Prod  ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁTrata Produto e versao								  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function A100Prod(cEntrada)       

    Local cRet	:= ""
                              
    If SubString(cEntrada,Len(cEntrada),1) == '1'
       cRet := SubString(cEntrada,1,4) //Produto
    Else 
       cRet := SubString(cEntrada,5,3)	//Versao
    EndIf     
    
Return cRet 

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSP100CD ╨Autor  ЁAlexander           ╨ Data Ё  02/05/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCancela os registros importados PTU						  ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Para cancelamento da importacao do A100..				  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSP100CD()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁDeclaracao de Variavel 																		Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nFor			:= 0
Private cSql      	:=""
Private cMsn		:=""
Private cFiltro		:=""
Private cCodLay 	:=""
Private nOperac		:=0
Private cNomArq		:=""
Private nQtdExc  	:= 0
Private aLinha   	:= {}
Private aDados   	:= {}
Private cPerg    	:= "PLP10C"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             					Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPergunta para selecao de arquivo contrato e subcontrato										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While .t.
	If Pergunte(cPerg,.T.)
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //ЁPegando o conteudo informado no pegunte												Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   cCodLay	:= AllTrim(mv_par01)
	   nOperac  := mv_par02
	   If Empty(cCodLay)
		  MsgInfo('LayOut Invalido!')
		  Loop
   	   EndIf
 	   Exit
   	Else
 	  Return
	EndIf
EndDo                 
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁProcura o Layout																				Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("DE9")
DbSetOrder(1)
If ! DE9->(MsSeek(xFilial("DE9")+cCodLay))
	MsgStop("Layout "+cCodLay+" nЦo encontrado.")
	Return
EndIf                      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCancelamente de acordo com o layout															Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cCodLay == "A100"
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Query para selecionar os arquivos de importacao do ptu									Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   cSql := " SELECT DISTINCT BA1_ARQEDI "
   cSql += " FROM "+RetSQLName("BA1")
   cSql += " WHERE BA1_FILIAL = '"+xFilial("BA1")+"'"
   cSql += " AND BA1_ARQEDI <> '' " 
   cSql += " AND D_E_L_E_T_ = ' ' "
   cSql += " ORDER BY BA1_ARQEDI "    
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁExecuta a Query   																		Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   PLSQuery(cSql,"QCAN")
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁMonta a matriz para exibir o nome do arquivo												Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If QCAN->(Eof())
      MsgInfo('NЦo existe(m) registro(s) IMPORTADO(S)!')
	  QCAN->(DbCloseArea())
	  DbSelectArea("DE9")
      Return
   EndIf
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁMonta a matriz para exibir o nome do arquivo												Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   While !QCAN->(Eof())
       AaDd(aDados,{QCAN->BA1_ARQEDI} ) 
       QCAN->(DbSkip())
   EndDo              
   QCAN->(DbCloseArea())
   DbSelectArea("DE9")
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁRetorna a linha selecionada																Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   aLinha  := PlsCriGen(aDados,{ {"Arquivo ","@!",100} },"Arquivos de Importacao",Nil,Nil)
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //ЁConfirmacao do cancelamento															Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If aLinha[1]                 
	   If nOperac == 1
	 	  cMsn := "Confirma o Cancelamento do LOTE"
	   Else
	 	  cMsn := "Confirma o Desbloqueio do LOTE"
	   EndIf	   
	   If !MsgYesNo(cMsn)
	      Return
	   EndIf      
	   
	   MsAguarde( {|| ProcCan() }, "Aguarde...","Preparando base.", .T.)
    EndIf	   
EndIf

Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁProcCan	╨Autor  ЁAlexander           ╨ Data Ё  02/05/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁProcessa Cancelamento ou Desbloqueio					  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ProcCan()

LOCAL nFor := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPega o nome do arquivo para cancelar os usuarios										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq := aDados[aLinha[2],1]
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMonta a query																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql := " SELECT BA1_FILIAL,BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG,BA1_DIGITO,BA1_CONEMP,"
cSql += " BA1_VERCON,BA1_SUBCON,BA1_VERSUB,BA1_ARQEDI,BA1_MATVID FROM "+RetSQLName("BA1")
cSql += " WHERE BA1_FILIAL = '"+xFilial("BA1")+"' AND BA1_ARQEDI = '"+ cNomArq +"'"
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY BA1_FILIAL,BA1_CODINT,BA1_CODEMP,BA1_MATRIC,BA1_TIPREG "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁExecuta a Query   																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSQuery(cSql,"QBA1")
QBA1->( DbGoTop() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁEnquanto existir usuario																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !QBA1->( Eof() )
	nFor++
	MsProcTxt(Iif(nOperac==1,'Cancelando ','Desbloqueando ')+'registro......: '+StrZero(nFor,5))
	ProcessMessage()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁInicia a transacao															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Begin Transaction
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	//ЁCancelamento															     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nOperac == 1
		++nQtdExc
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁExclui usuario															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
		P100DelReg( 'BA1','2', xFilial( 'BA1' ) + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO ) )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁCheca se pode excluir familia											 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BA1->( DbSetOrder(1) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPUSU + BA1_TIPREG + BA1_DIGITO
		If !BA1->( MsSeek( xFilial('BA1') + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) ) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁDeleta a familia														 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
			P100DelReg( 'BA3','1', xFilial( 'BA3' ) + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB ) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Deleta forma de cobranca familia			 		   				 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//BJK_FILIAL + BJK_CODOPE + BJK_CODEMP + BJK_MATRIC
			P100DelReg( 'BJK','1',xFilial( 'BJK' ) + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Deleta faixa etaria familia				 	       					Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//BBU_FILIAL + BBU_CODOPE + BBU_CODEMP + BBU_MATRIC + BBU_CODFOR + BBU_CODFAI
			P100DelReg( 'BBU','1',xFilial( 'BBU' ) + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Deleta cadastro de bloqueio/desbloqueio								Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//BCA_FILIAL + BCA_MATRIC + BCA_TIPREG + DTOS(BCA_DATA) + BCA_TIPO
			P100DelReg( 'BCA','1',xFilial( 'BCA' ) + QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC ) )
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁCheca se pode excluir a vida  											Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BA1->( DbSetOrder(7) ) //BA1_FILIAL + BA1_MATVID
		If !BA1->( MsSeek( xFilial('BA1') + QBA1->( BA1_MATVID ) ) )
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁDeleta a vida   														Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//BTS_FILIAL + BTS_MATVID
			P100DelReg( 'BTS','1', xFilial( 'BTS' ) + QBA1->( BA1_MATVID ) )
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Deleta Carencia							 		   						Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		//BFO_FILIAL + BFO_CODINT + BFO_CODEMP + BFO_MATRIC + BFO_TIPREG + BFO_CLACAR
		P100DelReg( 'BFO','1',xFilial( 'BFO' )+QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG ) )
	Else
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁDesbloqueio																 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
		If BA1->( MsSeek( xFilial( 'BA1' )+ QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO ) ) ) .And. !Empty(BA1->BA1_MOTBLO)
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁCheca se tem registro no arquivo de historico de bloqueio		Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BCA->( DbSetOrder(1) ) //BCA_FILIAL + BCA_MATRIC + BCA_TIPREG + DTOS(BCA_DATA) + BCA_TIPO
			If !BCA->( MsSeek( xFilial( 'BCA' )+ QBA1->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG ) ) ) .Or. BCA->BCA_TIPO <> '0'
				++nQtdExc
				BA1->( RecLock("BA1",.F.) )
				BA1->BA1_MOTBLO := ''
				BA1->BA1_DATBLO := stod("        ")
				BA1->( MsUnLock() )
			EndIf
		EndIf
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁFim da transacao																Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	End Transaction
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁProximo registro da query														Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	QBA1->(DbSkip())
EndDo
QBA1->(DbCloseArea())
DbSelectArea("DE9")
If nOperac == 1
	MsgInfo('Foi(ram) excluido(s) '+StrZero(nQtdExc,4)+' usuario(s) !')
Else
	If nQtdExc > 0
		MsgInfo('Foi(ram) desbloqueado(s) '+StrZero(nQtdExc,4)+' usuario(s) !')
	Else
		MsgInfo('NЦo Exite(m) usuario(s) bloqueado(s) pela importaГЦo!')
	EndIf
EndIf	  

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Angelo Sperandio      Ё Data Ё 05/02/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function CriaSX1()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                      					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local aRegs

	aRegs	:=	{}
	aadd(aRegs,{"PLP10C","01","LayOut "  ,"","","mv_ch1","C",05,0,0,"G","","mv_par01",""			 ,"","","","",""		  ,"","","","","","","","","","","","","","","","","","","",""})
	aadd(aRegs,{"PLP10C","02","OperaГЦo ","","","mv_ch2","N",01,0,0,"C","","mv_par02","Cancelamento","","","","","Desb. Lote","","","","","","","","","","","","","","","","","","","",""})
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza SX1                                                             					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PlsVldPerg(aRegs)
	
	If SX1->(msSeek("PLP100    02"))
		If Empty(SX1->X1_F3)
			SX1->(RecLock("SX1",.F.))
	   			SX1->(DbDelete())
	   		SX1->(MsUnLock())
	  	EndIf
	Endif

	If SX1->(msSeek("PLP100    03"))
		If Empty(SX1->X1_F3)
			SX1->(RecLock("SX1",.F.))
	   			SX1->(DbDelete())
	   		SX1->(MsUnLock())
	  	EndIf
	Endif

	If SX1->(msSeek("PLP100    04"))
		If Empty(SX1->X1_F3)
			SX1->(RecLock("SX1",.F.))
	   			SX1->(DbDelete())
	   		SX1->(MsUnLock())
	  	EndIf
	Endif

	
	aRegs	:=	{}
	aadd(aRegs,{"PLP100","01","LayOut "	 		  	     ,"","","mv_ch1","C",05,0,0,"G",""				  ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""	    ,""})
	aadd(aRegs,{"PLP100","02","Arquivo"	 			     ,"","","mv_ch2","C",60,0,0,"G",""				  ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BYRPLS","BYR"),""})
	aadd(aRegs,{"PLP100","03","Tp. Bloq. Usu. Bloqueado","","","mv_ch3","C",03,0,0,"G","!Empty(mv_par03)","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAEPLS","BAE"),""})
	aadd(aRegs,{"PLP100","04","Tp. Bloq. Importacao"	 ,"","","mv_ch4","C",03,0,0,"G","!Empty(mv_par04)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BAEPLS","BAE"),""})
	aadd(aRegs,{"PLP100","05","Dt. Bloq. Importacao"	 ,"","","mv_ch5","D",08,0,0,"G","!Empty(mv_par05)","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza SX1                                                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PlsVldPerg(aRegs)

	SX1->(DbSetOrder(1))
	If SX1->(MsSeek("PLP10002")) .And. SX1->X1_TAMANHO <> 60
	   SX1->(RecLock("SX1",.F.))
	   SX1->X1_TAMANHO := 60
	   SX1->(MsUnLock())  
	Endif                                                         
	
	
	
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁProcessaOkЁ Autor Ё Alexander 		    Ё Data Ё 16/09/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Processa o botao OK										  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function ProcessaOk(aLinha)

If P100Regist(aLinha,nBtnBrw)
   If P100Gra200(P100CriArq(cDirArq,cNomArq) )
	  If !Empty(aCritGeral) 
	     PLSCRIGEN(aCritGeral,{ {"Conteudo ","@!",20},{"Descricao ","@!",100} } ,"Ocorrencias do processamento ( CRITICA )",Nil,Nil)
	  EndIF   
      P100AbrArq('A200A',(cDirArq+'r'+substring(cNomArq,2,Len(cNomArq))) ,2,'Retorno da IMPORTACAO A100')
      MsgInfo('Foi gerado o arquivo A200 em: ' + cDirArq+'r'+substring(cNomArq,2,Len(cNomArq)))
   Else   
      MsgInfo('Erro na criacao do arquivo A200!')
   EndIf   
ElseIf nBtnBrw == 2 	
	MsgInfo('O arquivo ja foi importado.')
Else
	MsgInfo('Impossivel fazer IMPORTAгцO!')
EndIF

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Programa  ЁAJUSTASXB Ё Autor Ё                    Ё Data Ё 23.11.2011 Ё╠╠
╠╠цдддддддддддеддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o Ё 															Ё╠╠
╠╠юдддддддддддеддддддддддддедддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠|			  | 															|╠╠
╠╠юдддддддддддаддддддддддддедддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AJUSTASXB()
Local nJ 	:= 0, nI := 0
Local aSXB 	:= {}      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                             
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If SXB->(MsSeek("BYRPLS"+"5"+"01"+"01")) .and. Alltrim(SXB->XB_CONTEM) <> "M->&(READVAR())"
	RecLock("SXB")
	SXB->XB_CONTEM := "M->&(READVAR())"
	MsUnLock()
Endif  

Return()