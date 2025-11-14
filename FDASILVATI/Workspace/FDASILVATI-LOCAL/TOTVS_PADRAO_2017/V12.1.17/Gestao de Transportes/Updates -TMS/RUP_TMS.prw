#INCLUDE "PROTHEUS.CH"
#INCLUDE "RUP_TMS.CH"

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_TMS
@autor		: Eduardo Alberti
@descricao	: Atualização De Dicionários Para UpdDistr
@since		: Sep./2015
@using		: UpdDistr Para TMS
@review	:
@param		: 	cVersion 	: Versão do Protheus, Ex. ‘12’
				cMode 		: Modo de execução. ‘1’=Por grupo de empresas / ‘2’=Por grupo de empresas + filial (filial completa)
				cRelStart	: Release de partida. Ex: ‘002’ ( Este seria o Release no qual o cliente está)
				cRelFinish	: Release de chegada. Ex: ‘005’ ( Este seria o Release ao final da atualização)
				cLocaliz	: Localização (país). Ex: ‘BRA’
/*/
//---------------------------------------------------------------------------------------------------
Function RUP_TMS( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

	Local aArea 			:= GetArea()
	Local aArSX3			:= SX3->( GetArea() )
	Local aArSX7			:= SX7->( GetArea() )
	Local aArSX6			:= SX6->( GetArea() )
	Local aDicSX3       	:= {}
	Local aDicSX7       	:= {}
	Local aDicSX6			:= {}	
	Local nL				:= 0
	Local nAtu				:= 0
	Local lAtu				:= .F.	
	Local cAliasQry  		:= GetNextAlias()
	Local cQryDocTms 		:= ' '
	Local cAliasDA3			:= GetNextAlias()
	Local cQryAtvDmd		:= ' '
	Local cUpd				:= ''
	
	Default cVersion		:= ''
	Default cMode			:= '1'
	Default cRelStart		:= ''
	Default cRelFinish	:= ''
	Default cLocaliz		:= ''
	
	//-- Executa Uma Vez Por Empresa
	If cMode == "1"

		//-- Release Maior Ou Igual a '007'
		If cRelStart >= "007"
		
			//-- Colocado Os Comandos TmsLogMsg dentro Dos 'If's Acima Pois Repetia Muito No Console.Log
			TmsLogMsg(,STR0001 + 'RUP_TMS: ' + DtoC(dDataBase) + STR0002 + Time()) //-- ' Inicio RUP_TMS: '  ' Hora: '
			TmsLogMsg(,STR0003 + ' cMode = ' + cMode + Iif( cMode == '1', STR0004 , STR0005)) //-- 'Executando' 'Por Grupo De Empresas' 'Por Empresa + Filial'
			TmsLogMsg(,STR0006 + ' >= 007') //-- 'Release Inicial'

			//--------------------------------------------------------------------------------------------------------------//
			//--  Montagem Dos Vetores Dos Dicionarios Que Serão Ajustados Para Releases Maiores Que '007'                  //
			//--------------------------------------------------------------------------------------------------------------//
			
			//-- Ajustes Do Dicionário SX3
			aAdd(aDicSX3,{'DYL','DYL_DETPIC','X3_RELACAO','IF(INCLUI,"",TABELA("ET",DYL->DYL_CODPIC,.F.))'})
			//-- Ajustes Do Dicionário SX3 Para Divergencia De Produtos
			aAdd(aDicSX3,{'DDT','DDT_GREMBP','X3_VALID'  ,'Vazio() .Or. (ExistCpo("SX5","LY"+M->DDT_GREMBP) .And. DDTPosVl())'	})
			aAdd(aDicSX3,{'DDT','DDT_GREMBP','X3_F3'     ,'XLY'																			})
			aAdd(aDicSX3,{'DDT','DDT_DCEMBP','X3_RELACAO','IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"LY"+DDT->DDT_GREMBP,"X5_DESCRI")," ")'})
			aAdd(aDicSX3,{'DDT','DDT_DCEMBP','X3_INIBRW' ,'Posicione("SX5",1,xFilial("SX5")+"LY"+DDT->DDT_GREMBP,"X5_DESCRI")'	})
			aAdd(aDicSX3,{'DDT','DDT_GREMBI','X3_VALID'  ,'Vazio() .Or. ExistCpo("SX5","LY"+M->DDT_GREMBI)'						})
			aAdd(aDicSX3,{'DDT','DDT_GREMBI','X3_F3'     ,'XLY'																			})
			aAdd(aDicSX3,{'DDT','DDT_DCEMBI','X3_RELACAO','IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"LY"+DDT->DDT_GREMBI,"X5_DESCRI")," ")'})
			aAdd(aDicSX3,{'DDT','DDT_DCEMBI','X3_INIBRW' ,'Posicione("SX5",1,xFilial("SX5")+"LY"+DDT->DDT_GREMBI,"X5_DESCRI")'	})
			aAdd(aDicSX3,{'DY3','DY3_GRPEMB','X3_VALID'  ,'Vazio() .Or. ExistCpo("SX5","LY"+M->DY3_GRPEMB)'						})
			aAdd(aDicSX3,{'DY3','DY3_GRPEMB','X3_F3'     ,'XLY'																			})
			
			// TVRTHK - Retirado a obrigatoriedade (X3_OBRIGAT) e valor inicial (X3_RELACAO) dos campos abaixo.
			aAdd(aDicSX3,{'DEF','DEF_REGORI','X3_RELACAO','POSICIONE("DUY",1,XFILIAL("DUY")+M->DEF_CDRORI,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DEF','DEF_REGORI','X3_OBRIGAT'  , " " })
			aAdd(aDicSX3,{'DEF','DEF_DESTIP','X3_RELACAO','TMSVALFIELD("M->DEF_TIPTRA",.F.,"DEF_DESTIP")'})
			aAdd(aDicSX3,{'DEF','DEF_DESTIP','X3_OBRIGAT'  , " " })
			
			// Remoção da Obrigatoriedade do campo DF1_SRVCOL
			SX3->(DbSetOrder(2))
			If SX3->( MsSeek( "DF1_NCONTR" ) )
				 aAdd(aDicSX3,{'DF1','DF1_SRVCOL','X3_USADO', SX3->X3_USADO })
				 aAdd(aDicSX3,{'DF1','DF1_SRVCOL','X3_RESERV', SX3->X3_RESERV })						
				 aAdd(aDicSX3,{'DF1','DF1_SRVCOL','X3_OBRIGAT', SX3->X3_OBRIGAT })
				 aAdd(aDicSX3,{'DF1','DF1_SRVCOL','X3_BROWSE', SX3->X3_BROWSE })
			EndIF
			
			// Ajuste para Alterar e Real - Issue MLOG-137
			aAdd(aDicSX3,{'DTA','DTA_TIPAGD','X3_VISUAL' , 'A'})
			aAdd(aDicSX3,{'DTA','DTA_TIPAGD','X3_CONTEXT', 'R'})
			aAdd(aDicSX3,{'DTA','DTA_PRDAGD','X3_VISUAL' , 'A'})
			aAdd(aDicSX3,{'DTA','DTA_PRDAGD','X3_CONTEXT', 'R'})
			aAdd(aDicSX3,{'DTA','DTA_INIAGD','X3_VISUAL' , 'A'})
			aAdd(aDicSX3,{'DTA','DTA_INIAGD','X3_CONTEXT', 'R'})
			aAdd(aDicSX3,{'DTA','DTA_FIMAGD','X3_VISUAL' , 'A'})
			aAdd(aDicSX3,{'DTA','DTA_FIMAGD','X3_CONTEXT', 'R'})
			aAdd(aDicSX3,{'DTA','DTA_DATAGD','X3_VISUAL' , 'A'})
			aAdd(aDicSX3,{'DTA','DTA_DATAGD','X3_CONTEXT', 'R'})
			
			// Correção do inicializador - Issue MLOG-137
			aAdd(aDicSX3,{'DTA','DTA_DATAGD','X3_RELACAO','Iif(Inclui,CTOD("  /  /    "),TmsA210Agd("DYD_DATAGD"))'})
			
			// Correcao do inicializador - ISSUE: MLOG-2904
			aAdd(aDicSX3,{'DTQ','DTQ_DESROT','X3_RELACAO','IF(INCLUI,"",POSICIONE("DA8",1,XFILIAL("DA8")+DTQ->DTQ_ROTA,"DA8_DESC"))'})
		
			// Retirada do campo DTP_SITCTE do Browse, e alteração da propriedade X3_RELACAO do campo DT6_SITCTE  - Issue MLOG-1209
			aAdd(aDicSX3,{'DTP','DTP_SITCTE','X3_BROWSE','N'})
			aAdd(aDicSX3,{'DT6','DT6_SITCTE','X3_RELACAO','"0"'})

			//Ajustes Ref. ao Doc. Exigidos x Fornecedor	
			aAdd(aDicSX3,{'DD1','DD1_CODFOR','X3_VALID'  ,'ExistCpo("SA2",M->DD1_CODFOR) .And. ExistChav("DD1",M->DD1_CODFOR+M->DD1_LOJFOR,,"EXISTFOR")'						})
			
			// Retirada dos campos do Browse - Issue MLOG-27 
			aAdd(aDicSX3,{'DUL','DUL_DDD','X3_BROWSE','N'})
			aAdd(aDicSX3,{'DUL','DUL_TEL','X3_BROWSE','N'})

			// Retirada do campo DTP_SITCTE do Browse, e alteração da propriedade X3_RELACAO do campo DT6_SITCTE  - Issue MLOG-1209
			aAdd(aDicSX3,{'DTP','DTP_SITCTE','X3_BROWSE','N'})
			aAdd(aDicSX3,{'DT6','DT6_SITCTE','X3_RELACAO','"0"'})
			
			aAdd(aDicSX3,{'DF8','DF8_ROTA','X3_VISUAL' , 'A'})
			
			//Ajuste Issue MLOG-3236 - Erro na consulta genérica na tabela DTC
			aAdd(aDicSX3,{'DTC','DTC_REGDES','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRDES,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_REGCAL','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRCAL,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_REGPER','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRPER,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_RORRAT','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_UORRAT','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_EST")'})
			aAdd(aDicSX3,{'DTC','DTC_RCARAT','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_UCARAT','X3_RELACAO','Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_EST")'})
			aAdd(aDicSX3,{'DTC','DTC_REGDES','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRDES,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_REGCAL','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRCAL,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_REGPER','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRPER,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_RORRAT','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_UORRAT','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_EST")'})
			aAdd(aDicSX3,{'DTC','DTC_RCARAT','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_DESCRI")'})
			aAdd(aDicSX3,{'DTC','DTC_UCARAT','X3_BROWSE' ,'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_EST")'})
			
			//Ajuste Issue: MLOG-3427 - Erro na liberacao da viagem
			aAdd(aDicSX3,{'DUC','DUC_CODOBS','X3_RELACAO','IF(!INCLUI, MSMM(DUC->DUC_CODOBS,80), "")'})
			
			//DLOGTMS02-596 
			aAdd(aDicSX3,{'DT6','DT6_LOJDEV','X3_VISUAL' , 'A'})			
			aAdd(aDicSX3,{'DT6','DT6_CLIDEV','X3_VISUAL' , 'A'})			
			
			// Alterando USADO para que o campo DUL_BAIRRO que é obrigatório, possa ser acessado por outros modulos. 
			aAdd(aDicSX3,{'DUL','DUL_BAIRRO','X3_USADO'  , '€€€€€€€€€€€€€€'}) 
			aAdd(aDicSX3,{'DUL','DUL_BAIRRO','X3_VISUAL' , 'A'})					
			aAdd(aDicSX3,{'DUL','DUL_BAIRRO','X3_CONTEXT', 'R'})
			
			//Ajuste Issue: DLOGTMS01-756 - Inicializador padrao da IE
			aAdd(aDicSX3,{'DTC','DTC_INSREM','X3_RELACAO','TMA050INI("DTC_INSREM")'})
			aAdd(aDicSX3,{'DTC','DTC_INSDES','X3_RELACAO','TMA050INI("DTC_INSDES")'})
			aAdd(aDicSX3,{'DTC','DTC_INSCON','X3_RELACAO','TMA050INI("DTC_INSCON")'})
			aAdd(aDicSX3,{'DTC','DTC_INSDPC','X3_RELACAO','TMA050INI("DTC_INSDPC")'})			
		
			//--------------------------------------------------------------------------------------------------------------//			
			//-- Ajustes Do Dicionário SX6
			//--------------------------------------------------------------------------------------------------------------//		
			Aadd(aDicSX6,{'MV_NATTXBA','X6_TIPO','C'})
			Aadd(aDicSX6,{'MV_NATTXBA','X6_VALID','TmsX6Valid(X6_FIL, X6_VAR, X6_TIPO, X6_CONTEUD, X6_CONTSPA, X6_CONTENG)'} )                                                     

			//--------------------------------------------------------------------------------------------------------------//			
			//-- Ajustes Do Dicionário SX7
			//--------------------------------------------------------------------------------------------------------------//		
			aAdd(aDicSX7,{'DYL_CODPIC','001','X7_CHAVE','xFilial("SX5")+"ET"+M->DYL_CODPIC'})
			
			//-- Ajustes Do Dicionário SX7 Para Divergencia De Produtos
			aAdd(aDicSX7,{'DDT_GREMBI','001','X7_CHAVE','xFilial("SX5") + "LY" + M->DDT_GREMBI'})
			aAdd(aDicSX7,{'DDT_GREMBP','001','X7_CHAVE','xFilial("SX5") + "LY" + M->DDT_GREMBP'})
			
			//-- Exclusão de gatilhos da tabela DAU, relacionados ao campo DAU_CODFOR (somente o 1º gatilho será mantido).
			aAdd(aDicSX7,{'DAU_CODFOR','002','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','003','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','004','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','005','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','006','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','007','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','008','',''})
			aAdd(aDicSX7,{'DAU_CODFOR','009','',''})

			//-- Exclusão de gatilhos da tabela DAU, relacionados ao campo DAU_LOJFOR (somente o 1º gatilho será mantido).
			aAdd(aDicSX7,{'DAU_LOJFOR','002','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','003','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','004','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','005','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','006','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','007','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','008','',''})
			aAdd(aDicSX7,{'DAU_LOJFOR','009','',''})
			
			//-- Exclusão de gatilho antigo pois não é necessário na release 17
			aAdd(aDicSX7,{'DT2_TIPPND','001','',''})
			
			TmsLogMsg(," Atualização de Gatilhos DT5")
			//-- Exclusão de gatilho antigo na DT5, pois não é mais necessário
			aAdd(aDicSX7,{'DT5_DDD','001','',''})						
			aAdd(aDicSX7,{'DT5_DDD','002','',''})
			aAdd(aDicSX7,{'DT5_DDD','003','',''})
			aAdd(aDicSX7,{'DT5_DDD','004','',''})
			aAdd(aDicSX7,{'DT5_DDD','005','',''})
			aAdd(aDicSX7,{'DT5_DDD','006','',''})
			aAdd(aDicSX7,{'DT5_DDD','007','',''})
			aAdd(aDicSX7,{'DT5_DDD','008','',''})
			aAdd(aDicSX7,{'DT5_DDD','009','',''})
			aAdd(aDicSX7,{'DT5_DDD','010','',''})
			aAdd(aDicSX7,{'DT5_DDD','011','',''})
			aAdd(aDicSX7,{'DT5_TEL','001','',''})
			aAdd(aDicSX7,{'DT5_TEL','002','',''})
			aAdd(aDicSX7,{'DT5_TEL','003','',''})
			aAdd(aDicSX7,{'DT5_TEL','004','',''})
			aAdd(aDicSX7,{'DT5_TEL','005','',''})
			aAdd(aDicSX7,{'DT5_TEL','006','',''})
			aAdd(aDicSX7,{'DT5_TEL','007','',''})
			aAdd(aDicSX7,{'DT5_TEL','008','',''})
			aAdd(aDicSX7,{'DT5_TEL','009','',''})
			aAdd(aDicSX7,{'DT5_TEL','010','',''})
			aAdd(aDicSX7,{'DT5_TEL','011','',''})
			
			//--Exclusão do gatilho DIZ_STADCO
			aAdd(aDicSX7,{'DIZ_STADCO','001','',''})
			
			//--------------------------------------------------------------------------------------------------------------//
			//--  Atualização Do Dicionário De Dados (SX3).                                                                 //
			//--------------------------------------------------------------------------------------------------------------//
			TmsLogMsg(," Atualização de SX3 - Campos")
			nAtu := 0
			lAtu := .f.
			For nL := 1 To Len(aDicSX3)
			
				DbSelectArea("SX3")
				DbSetOrder(2)
				If MsSeek(PadR(aDicSX3[nL,2],Len(SX3->X3_CAMPO)))
				
					//-- Efetua Macro Substituição Do Dicionário
					If &(aDicSX3[nL,3]) <> PadR(aDicSX3[nL,4],Len(&(aDicSX3[nL,3])))
						
						nAtu ++
						lAtu := .t.
						
						RecLock("SX3",.F.)
						&("SX3->" + aDicSX3[nL,3]) := aDicSX3[nL,4]
						SX3->(MsUnlock())
						
					EndIf
				EndIf
				
				TmsLogMsg(,'   SX3 - ' + STR0007 + aDicSX3[nL,2] + STR0008 + aDicSX3[nL,3] + ' ' + Iif(lAtu, STR0009 , STR0010 )) //-- 'Campo: ' ' Propriedade: ' 'Atualizado' " Atualizado Anteriormente "
				lAtu := .f.
						
			Next nL
			
			TmsLogMsg(,STR0011 + Alltrim(Str(nAtu)) + STR0012 ) // 'Atualizado(s) ' ' Registros.'
			
			//--------------------------------------------------------------------------------------------------------------//
			//--  Atualização Do Dicionário De Parâmetros (SX6)                                                             //
			//--------------------------------------------------------------------------------------------------------------//
			TmsLogMsg(," Atualização de SX6 - Parâmetros")
			FsAtuSX6(aDicSX6 , cRelStart , cMode )
			
			//--------------------------------------------------------------------------------------------------------------//
			//--  Atualização Do Dicionário De Gatilhos (SX7).                                                              //
			//--------------------------------------------------------------------------------------------------------------//
			TmsLogMsg(," Atualização de SX7 - Gatilhos")
			nAtu := 0
			lAtu := .f.
			For nL := 1 To Len(aDicSX7)
			
				DbSelectArea("SX7")
				SX7->(DbSetOrder(1))
				
				If MsSeek(PadR(aDicSX7[nL,1],Len(SX7->X7_CAMPO)) + PadR(aDicSX7[nL,2],Len(SX7->X7_SEQUENC)) )
						
					//-- Exclusão dos gatilhos relacionados aos campos DAU_CODFOR e DAU_LOJFOR (somente o 1º gatilho será mantido).
					If aDicSX7[nL,1] = 'DAU_CODFOR' .Or. aDicSX7[nL,1] = 'DAU_LOJFOR'
						RecLock("SX7", .F.)
						dbDelete()
						MsUnlock()	
					
					//-- Exclusão de gatilho antigo pois não é necessário na release 17
					ElseIf aDicSX7[nL,1] == 'DT2_TIPPND' .And. PadR(aDicSX7[nL,2],Len(SX7->X7_SEQUENC)) == '001' .And. SX7->X7_PROPRI == 'S'
						RecLock("SX7", .F.)
						dbDelete()
						MsUnlock()						
					
					//-- Exclusão dos gatilhos relacionados aos campos DT5_DDD, DT5_TEL e DIZ_STADCO
					ElseIf aDicSX7[nL,1] == 'DT5_DDD' .OR. aDicSX7[nL,1] == 'DT5_TEL' .Or. aDicSX7[nL,1] == 'DIZ_STADCO'
						RecLock("SX7", .F.)
						dbDelete()
						MsUnlock()
					
					//-- Efetua Macro Substituição Do Dicionário
					ElseIf	&(aDicSX7[nL,3]) <> PadR(aDicSX7[nL,4],Len(&(aDicSX7[nL,3])))
					
						nAtu ++
						lAtu := .t.

						RecLock("SX7",.F.)
						&("SX7->" + aDicSX7[nL,3]) := aDicSX7[nL,4]
						SX7->(MsUnlock())
						
					EndIf
				EndIf
				
				TmsLogMsg(,'    SX7 - ' + STR0013 + aDicSX7[nL,1] + STR0014 + aDicSX7[nL,2] + STR0007 + aDicSX7[nL,3] + ' ' + Iif(lAtu, STR0009 , STR0010 )) //-- ' Gatilho: ' ' Sequencia: ' ' Campo: ' ' Atualizado ' " Atualizado Anteriormente " 
				lAtu := .f.
				
			Next nL
			TmsLogMsg(,STR0011 + Alltrim(Str(nAtu)) + STR0012 ) //-- ' Atualizado(s) ' ' Registros '
			
			//-- Migrador de Contratos de Clientes TMS
			#IFDEF TOP
				TmsLogMsg(,"Inicio Migrador de Contratos...")
				TmsMigCtrc(.F.)
				TmsLogMsg(,"Fim Migrador de Contratos...")
			#ENDIF	

			TmsLogMsg(,STR0015 + 'RUP_TMS: ' + DtoC(dDataBase) + STR0002 + Time()) //-- ' Fim ' ' Hora: '

		EndIf
		//Executa alteração de dicionário para Release superior ou igual a 12.1.16
		If cRelStart >= "016" 
		
			TmsLogMsg(,"Inicio Atualização DL5_DOCTMS...")
			SX3->(DbSetOrder(2))
			
			//Executa preenchimento do tipo de documento na tabela DL5
			If SX3->( MsSeek( "DL5_DOCTMS" ) )   

				cQuery := " SELECT Count(*) DL5_DOCTMS "
				cQuery += " FROM " + RetSqlName("DL5") 
				cQuery += " WHERE DL5_FILIAL = '" + xFilial("DL5") + "' "
				cQuery += " AND DL5_DOCTMS = ' ' "
				cQuery := ChangeQuery(cQuery)

				If TcSqlExec(cQuery) != 0
					TmsLogMsg(,"Erro ao verificar DL5_DOCTMS em branco, campo não atualizado.")
				Else 
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .T., .T.)
	
					If (cAliasQry)->DL5_DOCTMS > 0
						cQryDocTms := " UPDATE" + RetSqlName("DL5") + " SET DL5_DOCTMS = DT6_DOCTMS "
						cQryDocTms += " FROM " + RetSqlName("DT6") + "," + RetSqlName("DL5")
						cQryDocTms += " WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
						cQryDocTms += " AND DT6_FILDOC = DL5_FILDOC "
						cQryDocTms += " AND DT6_DOC = DL5_DOC "
						cQryDocTms += " AND DT6_SERIE  = DL5_SERIE "
						cQryDocTms += " AND DL5_DOCTMS = ' ' "
						cQryDocTms += " AND DL5_DOCTMS <> DT6_DOCTMS "

						If TcSqlExec(cQryDocTms) != 0
							MsgAlert("Erro ao atualizar campo DL5_DOCTMS, campo não atualizado.")
						EndIf
						TmsLogMsg(,"Fim Atualização DL5_DOCTMS...")
					Else 
						TmsLogMsg(,"Não possui o campo DL5_DOCTMS em branco. Campo já enconta-se atualizado!")
					EndIf
				EndIf
			EndIf
		Endif
		//DLOGTMS01-1936 - Criação campo DA3_GSTDMD
		If cRelStart >= "017" 
		
			TmsLogMsg(,"Inicio Atualização DA3_GSTDMD...")
			SX3->(DbSetOrder(2))
			
			//Executa preenchimento do campo Ativo em Gestão de Demandas na tabela DA3
			If SX3->( MsSeek( "DA3_GSTDMD" ) )   

				cQuery := " SELECT Count(*) DA3_GSTDMD "  
				cQuery += " FROM " + RetSqlName('DA3') + CRLF
				cQuery += " WHERE DA3_FILIAL = '" + xFilial("DA3") + "' " + CRLF
				cQuery += " AND DA3_GSTDMD = ' ' " + CRLF
				cQuery += " AND D_E_L_E_T_ = ' ' " + CRLF
				cQuery := ChangeQuery(cQuery)

				If TcSqlExec(cQuery) != 0
					TmsLogMsg(,"Erro ao verificar DA3_GSTDMD em branco, campo não atualizado.")
				Else 
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDA3, .T., .T.)
	
					If (cAliasDA3)->DA3_GSTDMD > 0
						cQryAtvDmd := " UPDATE " + RetSqlName("DA3") + CRLF
						cQryAtvDmd += " SET DA3_GSTDMD = '1' " + CRLF
						cQryAtvDmd += " FROM " + RetSqlName("DA3") + CRLF
						cQryAtvDmd += " WHERE DA3_FILIAL = '" + xFilial("DA3") + "' " + CRLF
						cQryAtvDmd += " AND DA3_GSTDMD = ' ' " + CRLF
						cQryAtvDmd += " AND D_E_L_E_T_ = ' ' " + CRLF

						If TcSqlExec(cQryAtvDmd) != 0
							MsgAlert("Erro ao atualizar campo DA3_GSTDMD, campo não atualizado.")
						EndIf
						TmsLogMsg(,"Fim Atualização DA3_GSTDMD...")
					Else 
						TmsLogMsg(,"Não possui o campo DA3_GSTDMD em branco. Campo já enconta-se atualizado!")
					EndIf
				EndIf
			EndIf
		Endif

	ElseIf cMode == "2"
		
		//--------------------------------------------------------------------------------------------------------------//			
		//-- Ajustes Do Dicionário SX6
		//--------------------------------------------------------------------------------------------------------------//		
		Aadd(aDicSX6,{'MV_NATTXBA','X6_TIPO','C'})
		Aadd(aDicSX6,{'MV_NATTXBA','X6_VALID','TmsX6Valid(X6_FIL, X6_VAR, X6_TIPO, X6_CONTEUD, X6_CONTSPA, X6_CONTENG)'} )                                                     

		//--------------------------------------------------------------------------------------------------------------//
		//--  Atualização Do Dicionário De Parâmetros (SX6)                                                             //
		//--------------------------------------------------------------------------------------------------------------//
		TmsLogMsg(," Atualização de SX6 - Parâmetros")
		FsAtuSX6(aDicSX6 , cRelStart , cMode )
	
	EndIf

	RestArea( aArSX7 )
	RestArea( aArSX3 )
	RestArea( aArSX6 )
	RestArea( aArea )

Return NIL

//-------------------------------
//-- Atualiza SX6
//-------------------------------
Static Function FsAtuSX6(aDicSX6, cRelStart, cMode )
Local nCount	:= 1 
Local cUpd 		:= ""
Local lDicInDB 	:= MPDicInDB()
Local cCampo	:= ""
Local cTipo		:= ""
Local cNewVar	:= ""
Local lAlt		:= .F. 

Default aDicSX6		:= {}
Default cRelStart	:= ""
Default cMode		:= "" //-- Modo de execução. ‘1’=Por grupo de empresas / ‘2’=Por grupo de empresas + filial (filial completa)

//-- Executa alteração de dicionário para Release superior ou igual a 12.1.17
If cRelStart >= "017" 
	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )

	For nCount := 1 To Len(aDicSX6)
		lAlt	:= .F. 
		cCampo 	:= aDicSX6[nCount,1]
		cTipo	:= aDicsX6[nCount,2]
		cNewVar	:= aDicSX6[nCount,3] 
		
		If lDicInDB .And. cMode == "1"

			cUpd := " UPDATE " + MPSysSqlName("SX6")
			cUpd += " SET " + cTipo + " = '" + cNewVar + "' "	
			cUpd += " WHERE X6_VAR 		= '" + cCampo  +"' "
			cUpd += " 	AND " + cTipo 	+ " != " + "'" + cNewVar + "'" 
			cUpd += " 	AND D_E_L_E_T_ 	= '' "

			lAlt	:= .T.

			If TCSqlExec(cUpd) < 0 
				lAlt := .F. 
			EndIf

		Else

			//-- Tratamento filial em branco
			If SX6->(MsSeek(Replicate(" ", FwSizeFilial())+ cCampo) )
				If SX6->(&(cTipo)) <> cNewVar
					RecLock("SX6",.F.)
					SX6->(&(cTipo)) := cNewVar
					MsUnlock()
					lAlt	:= .T. 
				EndIf
			EndIf

			//-- Tratamento Referente Empresa
			If SX6->(MsSeek(PadR(FwCompany(),FwSizeFilial())+cCampo))
				If SX6->(&(cTipo)) <> cNewVar
					RecLock("SX6",.F.)
					SX6->(&(cTipo)) := cNewVar
					MsUnlock()
					lAlt	:= .T. 
				EndIf
			EndIf
			
			//-- Tratamento Referente Empresa + Filial
			If SX6->(MsSeek(PadR(FwCompany()+FwUnitBusiness(),FwSizeFilial())+cCampo))
				If SX6->(&(cTipo)) <> cNewVar
					RecLock("SX6",.F.)
					SX6->(&(cTipo)) := cNewVar
					MsUnlock()
					lAlt	:= .T. 
				EndIf
			EndIf

			//-- Código Completo da Filial Atual
			If SX6->(MsSeek(FwCodFil()+ cCampo ))
				If SX6->(&(cTipo)) <> cNewVar
					RecLock("SX6",.F.)
					SX6->(&(cTipo)) := cNewVar
					MsUnlock()
					lAlt	:= .T. 
				EndIf
			EndIf

		EndIf
		
		If lAlt
			TmsLogMsg(,'    SX6 - ' + cCampo + ' atualizado. - '  +  cNewVar ) 
		EndIf

	Next nCount
EndIf

Return
