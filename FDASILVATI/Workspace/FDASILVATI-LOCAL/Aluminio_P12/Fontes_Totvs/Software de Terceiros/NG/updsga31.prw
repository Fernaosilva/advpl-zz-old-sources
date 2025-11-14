#INCLUDE "UPDSGACH.CH"
#Include "Protheus.ch"

#define UPDVERSAO nVersao
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA31()
Inclusao de campos adicionais na tabela TAX.   

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
User Function UPDSGA31()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA31INI() }
	Local nVersao := 2
	Local bFinish := {|| UPDSGA31FIM()}

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA31INI()
Funcao que carrega variaveis para alteracao do dicionario. 

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA31INI()
	
	Local cCombo   := STR0710 //"1=Tratamento;2=Reutilizacao;4=Disposicao Final;6=Sist. Armaz."
	Local cOrdem, cOrdemFr := "04"
	Local nTamSB1  := If((TAMSX3("B1_COD")[1])    < 1,15,(TAMSX3("B1_COD")[1]))
	Local nTamSC2  := If((TAMSX3("C2_NUM")[1])    < 1,6,(TAMSX3("C2_NUM")[1]))
	Local nTamQAA  := If((TAMSX3("QAA_MAT")[1])   < 1,10,(TAMSX3("QAA_MAT")[1]))
	Local nTamQI2  := If((TAMSX3("QI2_FNC")[1])   < 1,10,(TAMSX3("QI2_FNC")[1]))
	Local nTamCod  := If((TAMSX3("A2_COD")[1])    < 1,6,(TAMSX3("A2_COD")[1]))
	Local nTamLoj  := If((TAMSX3("A2_LOJA")[1])   < 1,2,(TAMSX3("A2_LOJA")[1]))
	Local cTAMC5   := If((TAMSX3("C5_MENPAD")[1]) < 1,3,(TAMSX3("C5_MENPAD")[1]))
	Local nTamEsp  := If((TAMSX3("C5_ESPECI1")[1])< 1,10,(TAMSX3("C5_ESPECI1")[1]))
	Local nTamVol  := If((TAMSX3("C5_VOLUME1")[1])< 1,5,(TAMSX3("C5_VOLUME1")[1]))
	Local nDecPes  := If((TAMSX3("C5_PESOL")[2])  < 1,4,(TAMSX3("C5_PESOL")[2]))
	Local nTamBru  := If((TAMSX3("C5_PBRUTO")[1]) < 1,11,(TAMSX3("C5_PBRUTO")[1]))
	Local nDecBru  := If((TAMSX3("C5_PBRUTO")[2]) < 1,4,(TAMSX3("C5_PBRUTO")[2]))
	Local nTamPes  := If((TAMSX3("C5_PESOL")[1])  < 1,11,(TAMSX3("C5_PESOL")[1]))
	Local cModoQI2 := "E"
	Local cModoTaf := "E"
	Local cModoTB2 := "C"
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("QI2")
		cModoQI2 := SX2->X2_MODO
	Endif
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TB2")
		cModoTB2 := SX2->X2_MODO
	Endif
	
	If dbSeek("TAF")
		cModoTAF := SX2->X2_MODO
	Endif
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("TB6_TIPO")
		cCombo := AllTrim(SX3->X3_CBOX)
	Endif
	
	aSXA	  := {}
	aSIX 	  := {}
	aSX2 	  := {}
	aSX3 	  := {}
	aSX6 	  := {}
	aSX7 	  := {}
	aSX9 	  := {}
	aSXB 	  := {}
	aHelp	  := {}
	aSx3Alter := {}

	//-----------------
	// PREPARANDO SX2
	//-----------------
	aAdd(aSX2,{'TB5' ,Nil ,Nil	   ,Nil		,Nil	 ,Nil				,Nil															})
	aAdd(aSX2,{'TAR' ,Nil ,Nil	   ,Nil		,Nil	 ,Nil				,NIL															})
	aAdd(aSX2,{'TAX' ,Nil ,Nil	   ,Nil		,Nil	 ,Nil	   			,NIL															})
	aAdd(aSX2,{"TB2" ,Nil ,Nil	   ,Nil		,Nil	 ,Nil		  		,NIL															})
	aAdd(aSX2,{"DA4" ,Nil ,Nil	   ,Nil		,Nil	 ,Nil		  		,NIL															})
	aAdd(aSX2,{'SA4' ,Nil ,Nil	   ,Nil		,Nil	 ,Nil				,Nil															})
	aAdd(aSX2,{'TEK' ,Nil ,STR0858 ,STR0858 ,STR0858 ,cModoTB2			,"TEK_FILIAL+TEK_CODRES+TEK_ANO"								})  //"Contrato de Trat. de Res."	
	aAdd(aSX2,{"TEO" ,Nil ,STR0921 ,STR0921 ,STR0921 ,Nil				,"TEO_FILIAL+TEO_CODRES+DTOS(TEO_DATHIS)+TEO_HORHIS+TEO_OPERAC"	})//"Historico de Residuos"
	aAdd(aSX2,{'TEL' ,Nil ,STR0922 ,STR0922 ,STR0922 ,"C"				,"TEL_FILIAL+TEL_PLACA+TEL_TRANSP"								})//"CADASTRO DE CAMINHOES"
	aAdd(aSX2,{"TF0" ,Nil ,STR0009 ,STR0009 ,STR0009 ,"E"				,"TF0_FILIAL+TF0_CODCOM"										})//"Composição de carga "
	aAdd(aSX2,{"TF1" ,Nil ,STR0711 ,STR0711 ,STR0711 ,NGSX2MODO("TAX")	,"TF1_FILIAL+TF1_CODRES+TF1_CODPOL+DTOS(TF1_DATA)"				})//"COEFICIENTE POLUENTE POR RESIDUO"
	aAdd(aSX2,{"TF2" ,Nil ,STR0712 ,STR0712 ,STR0712 ,NGSX2MODO("TAX")	,"TF2_FILIAL+TF2_CODRES+TF2_ANO"								})//"MONITORAMENTO DO RESÍDUO"
	aAdd(aSX2,{"TF3" ,Nil ,STR0010 ,STR0010 ,STR0010 ,"E"	   			,"TF3_FILIAL+TF3_CODCOM+TF3_CODFMR"								})//"Itens da Composição da Carga"
	aAdd(aSX2,{"TF4" ,Nil ,STR0778 ,STR0778 ,STR0778 ,"E"	   			,"TF4_FILIAL+TF4_CODCOM+TF4_TIPVEI+TF4_PLACA"					})//"Veiculos do Manifesto"
	aAdd(aSX2,{'TF5' ,Nil ,STR0783 ,STR0783 ,STR0783 ,cModoQI2			,"TF5_FILIAL+TF5_CODFMR"										})//"Cadastro de FMRS"
	aAdd(aSX2,{'TF6' ,Nil ,STR0005 ,STR0005 ,STR0005 ,cModoQI2			,"TF6_FILIAL+TF6_CODFMR+TF6_MAT"								})//"Responsáveis FMR"
	aAdd(aSX2,{'TF7' ,Nil ,STR0784 ,STR0784 ,STR0784 ,cModoTAF 			,"TF7_FILIAL+TF7_DEPTO+TF7_CODIGO"								})//"Pontos de Coleta"
	aAdd(aSX2,{'TF8' ,Nil ,STR0004 ,STR0004 ,STR0004 ,cModoQI2			,"TF8_FILIAL+TF8_CODFMR+TF8_SEQUEN"								})//"Acondics. FMR"
	aAdd(aSX2,{'TF9' ,Nil ,STR0785 ,STR0785 ,STR0785 ,cModoQI2			,"TF9_FILIAL+TF9_CODFMR+TF9_DTALT+TF9_HRALT+TF9_STATUS"			})//"Hist. Cadastro de FMRS"
	aAdd(aSX2,{'TFA' ,Nil ,STR0007 ,STR0007 ,STR0007 ,cModoQI2 			,"TFA_FILIAL+TFA_CODFMR+TFA_DTALT+TFA_HRALT+TFA_SEQUEN"			})//"Hist. Acondics. FMR"
	aAdd(aSX2,{'TFB' ,Nil ,STR0008 ,STR0008 ,STR0008 ,cModoQI2 	   		,"TFB_FILIAL+TFB_CODFMR+TFB_DTALT+TFB_HRALT+TFB_MAT"			})//"Hist. Responsáveis FMR"
	aAdd(aSX2,{"TFC" ,Nil ,STR0786 ,STR0786 ,STR0786 ,Nil	   			,"TFC_FILIAL+TFC_CODIBA"										})//"Cod. Ibama"
	aAdd(aSX2,{'TFD' ,Nil ,STR0974 ,STR0974 ,STR0974 ,"C"				,"TFD_FILIAL+TFD_PLACA+TFD_TRANSP"								})//"Cadastro de Cavalo"
	aAdd(aSX2,{'TFE' ,Nil ,STR0975 ,STR0975 ,STR0975 ,"C"				,"TFE_FILIAL+TFE_PLACA+TFE_TRANSP"								})
	
	//Procura ordem do campo FORREC
	dbSelectArea("SX3")
	dbSetOrder(2)
	If !dbSeek("TB2_TPRECE")
		If dbSeek("TB2_FORNEC")
			cOrdemFr := SX3->X3_ORDEM
		Endif
		cOrdem := cOrdemFr
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("TB2"+cOrdem)
		While !eof() .and. SX3->X3_ARQUIVO == "TB2"
			If FindFunction("Soma1Old")
				cOrdem := Soma1Old(AllTrim(cOrdem))
			Else
				cOrdem := Soma1(AllTrim(cOrdem))
			EndIf
			AADD(aSx3Alter,{SX3->X3_ARQUIVO,SX3->X3_CAMPO,"X3_ORDEM",cOrdem})
			dbSelectArea("SX3")
			dbSkip()
		End
	Else
		cOrdem := SX3->X3_ORDEM
	Endif
	
	//--------------------
	//PREPARANDO SX3ALTER
	//--------------------
	AADD(aSx3Alter,{"TB5" ,"TB5_FORNEC"	 ,"X3_VALID"	,'EXISTCPO("SA2",M->TB5_FORNEC) .AND. SGA280REC()'	})
	AADD(aSx3Alter,{"TB5" ,"TB5_FORNEC"	 ,"X3_OBRIGAT"	,X3_X3OBRIG											})
	AADD(aSx3Alter,{"TB5" ,"TB5_FORNEC"	 ,"X3_TITULO" 	,"Receptor"											})
	AADD(aSx3Alter,{"TB5" ,"TB5_FORNEC"	 ,"X3_DESCRIC"	,"Código do Receptor"								})
	AADD(aSx3Alter,{"TB5" ,"TB5_DESC"  	 ,"X3_TITULO" 	,"Desc. Recep."										})
	AADD(aSx3Alter,{"TB5" ,"TB5_DESC"  	 ,"X3_DESCRIC"	,"Descrição do Receptor"							})
	
	aAdd(aSX3Alter, {"TAX" ,"TAX_CLASSE" ,"X3_CBOX"		, STR0734							}) //"1=Classe I-Perigoso;2=Classe II A-Não Perigoso;3=Classe II B-Não Perigoso"
	aAdd(aSX3Alter, {"TAX" ,"TAX_CLASSE" ,"X3_CBOXSPA"	, STR0734							}) //"1=Classe I-Perigoso;2=Classe II A-Não Perigoso;3=Classe II B-Não Perigoso"
	aAdd(aSX3Alter, {"TAX" ,"TAX_CLASSE" ,"X3_CBOXENG"	, STR0734							}) //"1=Classe I-Perigoso;2=Classe II A-Não Perigoso;3=Classe II B-Não Perigoso"
	aAdd(aSX3Alter, {"TAX" ,"TAX_CLASSE" ,"X3_VALID"	, "SG140VCL()"						})
	aAdd(aSX3Alter, {"TB2" ,"TB2_TIPO"	 ,"X3_WHEN"		,"Inclui"							})
	aAdd(aSX3Alter, {"TB2" ,"TB2_FORNEC" ,"X3_VALID"	,"SGA170VAL()"						})
	aAdd(aSX3Alter, {"TB2" ,"TB2_FORNEC" ,"X3_WHEN"		,"SG170WHEN('TB2_FORNEC')"			})
	aAdd(aSX3Alter, {"TB2" ,"TB2_DESFOR" ,"X3_INIBRW"	,"SG170REL('NOME',TB2->TB2_TPRECE)"	})
	aAdd(aSX3Alter, {"TB2" ,"TB2_DESFOR" ,"X3_RELACAO"	,"SG170REL('NOME',TB2->TB2_TPRECE)"	})	
	aAdd(aSx3Alter, {"TB0" ,"TB0_CODRES" ,"X3_WHEN" 	,"!lFMR"							})
	aAdd(aSx3Alter, {"TB0" ,"TB0_QTDE"   ,"X3_WHEN"		,"!lFMR"							})
	
	//-----------------
	//PREPARANDO SIX
	//-----------------
	aAdd(aSix,{'TB5' ,"3" ,'TB5_FILIAL+TB5_FORNEC+TB5_LOJA+TB5_CODLAM'					 ,STR0996 ,STR0996 ,STR0996 ,"S" ,"S" })//"Receptor+Loja+Licença"
	aAdd(aSix,{"TEK" ,"1" ,"TEK_FILIAL+TEK_CODRES+TEK_ANO"								 ,STR0859 ,STR0859 ,STR0859 ,"S" ,"S" })//"Cod. Resíduo + Ano Vigen."
	aAdd(aSix,{"TEK" ,"2" ,"TEK_FILIAL+TEK_CODIGO"									     ,STR0860 ,STR0860 ,STR0860 ,"S" ,"S" })//"Contrato"
	aAdd(aSix,{"TEO" ,"1" ,"TEO_FILIAL+TEO_CODRES+DTOS(TEO_DATHIS)+TEO_HORHIS+TEO_OPERAC",STR0923 ,STR0923 ,STR0923 ,"S" ,"S" })//"Residuo + Data + Hora + Operacao"
	aAdd(aSix,{'TEL' ,'1' ,'TEL_FILIAL+TEL_PLACA+TEL_TRANSP'							 ,STR0924 ,STR0924 ,STR0924 ,"S" ,"S" })//'Placa+Transport.'
	aAdd(aSix,{"TF0" ,"1" ,"TF0_FILIAL+TF0_CODCOM"										 ,STR0130 ,STR0130 ,STR0130 ,"U" ,"S" })//"Cod Composi."
	aAdd(aSix,{"TF0" ,"2" ,"TF0_FILIAL+TF0_CODRES"										 ,STR0779 ,STR0779 ,STR0779 ,"U" ,"S" })//"Cod Residuo"
	aAdd(aSix,{"TF0" ,"3" ,"TF0_FILIAL+TF0_NUMMTR"										 ,STR0039 ,STR0039 ,STR0039 ,"U" ,"S" })//"Numero MTR"
	aAdd(aSix,{"TF1" ,"1" ,"TF1_FILIAL+TF1_CODRES+TF1_CODPOL+DTOS(TF1_DATA)"			 ,STR0713 ,STR0713 ,STR0713 ,"S" ,"S" })//"Resíduo + Poluente + Data"										
	aAdd(aSix,{"TF2" ,"1" ,"TF2_FILIAL+TF2_CODRES+TF2_ANO"								 ,STR0714 ,STR0714 ,STR0714 ,"S" ,"S" })//"Resíduo + Ano"
	aAdd(aSix,{"TF3" ,"1" ,"TF3_FILIAL+TF3_CODCOM+TF3_CODFMR"							 ,STR0780 ,STR0780 ,STR0780 ,"U" ,"S" })//"Cod Composi. + Cod. FMR"
	aAdd(aSix,{"TF3" ,"2" ,"TF3_FILIAL+TF3_CODFMR"										 ,STR0781 ,STR0781 ,STR0781 ,"U" ,"S" })//"Cod. FMR"
	aAdd(aSix,{"TF4" ,"1" ,"TF4_FILIAL+TF4_CODCOM+TF4_TIPVEI+TF4_PLACA"					 ,STR0782 ,STR0782 ,STR0782 ,"U" ,"S" })//"Cod. Compos. + Tipo Veiculo + Cod. Veiculo"
	aAdd(aSix,{"TF5" ,"1" ,"TF5_FILIAL+TF5_CODFMR"										 ,STR0781 ,STR0781 ,STR0781 ,"S" ,"S" })//"Cod. FMR"
	aAdd(aSix,{"TF5" ,"2" ,"TF5_FILIAL+TF5_DEPTO+TF5_CODPNT+TF5_CODRES+TF5_STATUS"		 ,STR0798 ,STR0798 ,STR0798 ,"S" ,"S" })//"Departamento + Ponto Coleta + Resíduo + Status"
	aAdd(aSix,{"TF5" ,"3" ,"TF5_FILIAL+TF5_CODRES+TF5_DEPTO+TF5_STATUS"					 ,STR0799 ,STR0799 ,STR0799 ,"S" ,"S" })//"Resíduo + Departamento + Status"
	aAdd(aSix,{"TF5" ,"4" ,"TF5_FILIAL+TF5_STATUS+TF5_CODRES"							 ,STR0800 ,STR0800 ,STR0800 ,"S" ,"S" })//"Status + Resíduo"
	aAdd(aSix,{"TF5" ,"5" ,"TF5_FILIAL+DTOS(TF5_DATA)+TF5_CODRES+TF5_STATUS"			 ,STR0801 ,STR0801 ,STR0801 ,"S" ,"S" })//"Data + Resíduo + Status"
	aAdd(aSix,{"TF5" ,"6" ,"TF5_FILIAL+TF5_CODOCO"										 ,STR0029 ,STR0029 ,STR0029 ,"S" ,"S" })//"Ocorrência"
	aAdd(aSix,{"TF5" ,"7" ,"TF5_FILIAL+TF5_FNC"											 ,STR0030 ,STR0030 ,STR0030 ,"S" ,"S" })//"Cód. FNC"
	aAdd(aSix,{"TF6" ,"1" ,"TF6_FILIAL+TF6_CODFMR+TF6_MAT"								 ,STR0032 ,STR0032 ,STR0032 ,"S" ,"S" })//"Cod. FMR + Usuário"
	aAdd(aSix,{"TF6" ,"2" ,"TF6_FILIAL+TF6_MAT+TF6_CODFMR"								 ,STR0033 ,STR0033 ,STR0033 ,"S" ,"S" })//"Usuário + Cod. FMR"
	aAdd(aSix,{"TF7" ,"1" ,"TF7_FILIAL+TF7_DEPTO+TF7_CODIGO+TF7_DESCRI"					 ,STR0802 ,STR0802 ,STR0802 ,"S" ,"S" })//"Departamento + Codigo + Descricao"
	aAdd(aSix,{"TF7" ,"2" ,"TF7_FILIAL+TF7_DEPTO+TF7_DESCRI+TF7_CODIGO"					 ,STR0803 ,STR0803 ,STR0803 ,"S" ,"S" })//"Departamento + Descricao + Codigo"
	aAdd(aSix,{"TF8" ,"1" ,"TF8_FILIAL+TF8_CODFMR+TF8_SEQUEN"							 ,STR0804 ,STR0804 ,STR0804 ,"S" ,"S" })//"Cod. FMR + Sequencia"
	aAdd(aSix,{"TF9" ,"1" ,"TF9_FILIAL+TF9_CODFMR+DTOS(TF9_DTALT)+TF9_HRALT+TF9_STATUS"	 ,STR0034 ,STR0034 ,STR0034 ,"S" ,"S" })//"Cod. FMR + Data Alteração + Hora Alteração + Status"
	aAdd(aSix,{"TFA" ,"1" ,"TFA_FILIAL+TFA_CODFMR+DTOS(TFA_DTALT)+TFA_HRALT+TFA_SEQUEN"	 ,STR0805 ,STR0805 ,STR0805 ,"S" ,"S" })//"Cod. FMR + Data Alteração + Hora Alteração + Sequencia"
	aAdd(aSix,{"TFB" ,"1" ,"TFB_FILIAL+TFB_CODFMR+DTOS(TFB_DTALT)+TFB_HRALT+TFB_MAT"	 ,STR0036 ,STR0036 ,STR0036 ,"S" ,"S" })//"Cod. FMR + Data Alteração + Hora Alteração + Usuário"
	aAdd(aSix,{"TFC" ,"1" ,"TFC_FILIAL+TFC_CODIBA"										 ,STR0786 ,STR0786 ,STR0786 ,"S" ,"S" })//"Cod. Ibama"
	aAdd(aSix,{'TFD' ,'1' ,'TFD_FILIAL+TFD_PLACA+TFD_TRANSP'							 ,STR0924 ,STR0924 ,STR0924 ,"S" ,"S" })//'Placa+Transport.'
	aAdd(aSix,{'TFD' ,'2' ,'TFD_FILIAL+TFD_CAVALO'										 ,STR0959 ,STR0959 ,STR0959 ,"S" ,"S" })//"cavalo"
	aAdd(aSix,{'TFD' ,'3' ,'TFD_FILIAL+TFD_TRANSP'										 ,STR0397 ,STR0397 ,STR0397 ,"S" ,"S" })//"Transport."
	aAdd(aSix,{'TFD' ,'4' ,'TFD_FILIAL+TFD_STATUS'										 ,STR0090 ,STR0090 ,STR0090 ,"S" ,"S" })//Status
	aAdd(aSix,{'TFE' ,'1' ,'TFE_FILIAL+TFE_PLACA+TFE_TRANSP'							 ,STR0924 ,STR0924 ,STR0924 ,"S" ,"S" })
	aAdd(aSix,{'TFE' ,'2' ,'TFE_FILIAL+TFE_CARRET'										 ,STR0960 ,STR0960 ,STR0960 ,"S" ,"S" })
	aAdd(aSix,{'TFE' ,'3' ,'TFE_FILIAL+TFE_TRANSP'										 ,STR0397 ,STR0397 ,STR0397 ,"S" ,"S" })
	aAdd(aSix,{'TFE' ,'4' ,'TFE_FILIAL+TFE_STATUS'										 ,STR0090 ,STR0090 ,STR0090 ,"S" ,"S" })

	//-----------------
	// PREPARANDO SX3 
	//-----------------
	cPxTB5 :=  NGSX3PROXORD('TB5')

	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_CODLAM','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing. ## "Licença"
				STR0049,STR0049,STR0049,;//Desc. Port.,Desc.Esp.,Desc.Ing. ## "Código Licença Ambiental"
				'@!',;//Picture
				'ExistCpo("TA0",M->TB5_CODLAM) .AND. SGA280LA()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Descrição"
				STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #"Desc. Licença Ambiental"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TA0->(VDISP(TB5->TB5_CODLAM,"TA0_EMENTA"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing. ## "Dt. Validade"
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. ##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGAA280DAT()',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #"Status" 
				STR0981,STR0981,STR0981,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #"Status do Receptor"
				'@!',;//Picture
				'PERTENCE("12") .AND. SGA280STA()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TB5_DATAVA < dDATABASE,"2",TB5->TB5_STATUS),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0190,STR0190,STR0190,;//Box Port.,Box Esp.,Box Ing.	##'1=Ativa;2=Inativa'
				'','M->TB5_DATAVA >= dDATABASE','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_MOTIVO','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0929,STR0929,STR0929,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Motivo Inat."
				STR0930,STR0930,STR0930,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Motivo da Inatividade"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TB5_DATAVA < dDATABASE,"Licença vencida",TB5->TB5_MOTIVO),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','M->TB5_STATUS == "2" .AND. M->TB5_DATAVA >= dDATABASE','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_DOCFIL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0191,STR0191,STR0191,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Filial Docum"
				STR0192,STR0192,STR0192,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Filial do Documento"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	cPxTB5 := If(FindFunction("Soma1Old"),PADL(Soma1Old(cPxTB5),2),PADL(Soma1(cPxTB5),2))
	aAdd(aSX3,{	'TB5',cPxTB5,'TB5_DOCTO','C',16,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0041,STR0041,STR0041,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Documento"
				STR0193,STR0193,STR0193,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Documento Relacionado"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				 	
	aAdd(aSX3,{	'DA4',Nil,'DA4_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0925,STR0925,STR0925,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,'þA','','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0204,STR0204,STR0204,;//Box Port.,Box Esp.,Box Ing.	##'1=Ativo;2=Inativo'
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
  	aAdd(aSX3,{	'DA4',Nil,'DA4_TRANSP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0882,STR0882,STR0882,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'DA4_COD',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// SA4 
	//-----------------
	aAdd(aSX3,{	'SA4',Nil,'A4_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0189,STR0189,STR0189,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->A4_DATAVA < dDATABASE,"2",SA4->A4_STATUS),"")',;//Relacao
				'',1,'þA','','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0190,STR0190,STR0190,;//Box Port.,Box Esp.,Box Ing.	//'1=Ativa;2=Inativa'
				'','M->A4_DATAVA >= dDATABASE','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'SA4',Nil,'A4_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//-----------------
	// TAR  
	//-----------------	
	aAdd(aSX3,{	'TAR',Nil,'TAR_DETAL','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0735,STR0735,STR0735,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0735,STR0735,STR0735,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra					
	//-----------------
	// TAX 
	//-----------------
	aAdd(aSX3,{	'TAX',Nil,'TAX_IDENTI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0736,STR0736,STR0736,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0737,STR0737,STR0737,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'Pertence("1234") .and. SG140VID()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0738,;//Box Port.
				STR0738,;//Box Esp.
				STR0738,;//Box Ing.
				'','SG140WID()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
		aAdd(aSX3,{	'TAX',,'TAX_IBAMA','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					"Cod. Ibama","Cod. Ibama","Cod. Ibama",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					"Codigo do Ibama","Codigo do Ibama","Codigo do Ibama",;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TFC",M->TAX_IBAMA)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TFC',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
									
	//-----------------
	// TB2 
	//-----------------
	aAdd(aSX3,{	'TB2',cOrdemFr,'TB2_TPRECE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0362,STR0362,STR0362,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0363,STR0363,STR0363,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'Pertence("12") .and. SGA280LIMPA("TB2_FORNEC","SA1",aLimpa,,,"TB2_FORNEC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0175,STR0175,STR0175,;//Box Port.,Box Esp.,Box Ing.
				'','lExterno','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB2',Nil,'TB2_SEGUN1','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0788,STR0788,STR0788,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0789,STR0789,STR0789,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'999.99',;//Picture
				'Positivo()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TB2',Nil,'TB2_SEGUN2','N',6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0790,STR0790,STR0790,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0791,STR0791,STR0791,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'999.99',;//Picture
				'Positivo()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TB2',Nil,'TB2_TPLATI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0792,STR0792,STR0792,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0793,STR0793,STR0793,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(Inclui,"1",TB2->TB2_TPLATI)',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0796,STR0796,STR0796,;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB2',Nil,'TB2_TPLONG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0794,STR0794,STR0794,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0795,STR0795,STR0795,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0797,STR0797,STR0797,;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//---------------
	//TEK - CONTRATOS
	//---------------	
	aAdd(aSX3,{	'TEK',Nil,'TEK_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEK',Nil,'TEK_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0860,STR0860,STR0860,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0861,STR0861,STR0861,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'FreeForUse("TEK")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TEK","TEK_CODIGO"),TEK->TEK_CODFMR)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEK',Nil,'TEK_FORNEC','C',nTamCod,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0862,STR0862,STR0862,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0862,STR0862,STR0862,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("SA2",M->TEK_FORNEC)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,TB2->TB2_FORNEC,TEK->TEK_FORNEC)',;//Relacao
					'SA2',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					

	aAdd(aSX3,{	'TEK',Nil,'TEK_DESFOR','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0863,STR0863,STR0863,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0864,STR0864,STR0864,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SA2->(VDISP(M->TEK_FORNEC,"SA2->A2_NOME"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SA2->(VDISP(TEK->TEK_FORNEC,"SA2->A2_NOME"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEK',Nil,'TEK_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0865,STR0865,STR0865,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0866,STR0866,STR0866,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,AllTrim(Str(Year(dDataBase))),TEK->TEK_ANO)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
    
	aAdd(aSX3,{ 'TEK',Nil,'TEK_CODRES',"C",TAMSX3("B1_COD")[1],0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0038,STR0038,STR0038,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              'ExistCpo("SB1",M->TEK_CODRES)' ,; //Valid
	              X3_NAOALTERA_USADO,;//Usado
	              " " ,;//Relacao
	              'SB1',1,X3_OBRIGAT_RESERV," ","S",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","Ç",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder
	              
	aAdd(aSX3,{	'TEK',Nil,'TEK_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0867,STR0867,STR0867,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0868,STR0868,STR0868,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					"NGSEEK('SB1',M->TEK_CODRES,01,'SB1->B1_DESC')",;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TEK->TEK_CODRES,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TEK',Nil,'TEK_VLTONE','N',12,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0869,STR0869,STR0869,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0870,STR0870,STR0870,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra 
	//-----------------
	// TEO 
	//-----------------				
	aAdd(aSX3,{ 'TEO',,'TEO_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_NAOUSADO_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TEO',,'TEO_CODRES',"C",TAMSX3("TAX_CODRES")[1],0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0871,STR0871,STR0871,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0872,STR0872,STR0872,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,; //Valid
	              X3_NAOALTERA_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","Ç",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," ","030"," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TEO',,'TEO_DATHIS',"D",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0074,STR0074,STR0074,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0873,STR0873,STR0873,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_NAOALTERA_USADO,; //Usado
	              " " ,;//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","Ç",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TEO',,'TEO_HORHIS',"C",5,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0132,STR0132,STR0132,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0874,STR0874,STR0874,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_NAOALTERA_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","Ç",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TEO',,'TEO_USUARI',"C",15,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0116,STR0116,STR0116,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0875,STR0875,STR0875,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_NAOALTERA_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","Ç",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TEO',,'TEO_OPERAC',"C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0876,STR0876,STR0876,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0877,STR0877,STR0877,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_USADO_RESERV,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              STR0926,STR0926,STR0926,;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     }) 
	//-----------------
	// TEL 
	//-----------------              
	aAdd(aSX3,{'TEL','01','TEL_FILIAL','C',02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'' ,;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'' ,;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
				'',;//VldUser
				'','','',; //Box Port.,Box Esp.,Box Ing.
				'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{'TEL','02','TEL_PLACA','C',08,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0179,STR0179,STR0179,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0878,STR0878,STR0878,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				'EXISTCHAV("TEL",M->TEL_PLACA+M->TEL_TRANSP)' ,;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'' ,;//Relacao
				'SGAPLA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
				
	aAdd(aSX3,{'TEL','03','TEL_CODCAM','C',08,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0879,STR0879,STR0879,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0880,STR0880,STR0880,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				' ' ,;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'' ,;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",'',;//Propri,Browse,Visual,Context,Obrigat
				'',;//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				

	aAdd(aSX3,{'TEL','04','TEL_NOMCAM','C',40,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0194,STR0194,STR0194,;//Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0881,STR0881,STR0881,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'DA3->(VDISP(TEL->TEL_CODCAM,"DA3_DESC"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','IF(DA3->(DbSeek(xFilial("DA3")+TEL->TEL_CODCAM)),DA3->DA3_DESC,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
				
	aAdd(aSX3,{	'TEL','05','TEL_TRANSP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0882,STR0882,STR0882,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'DA4_COD',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEL','06','TEL_NOMTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0927,STR0927,STR0927,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0927,STR0927,STR0927,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'cA4_NOME',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','cA4_NOME','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEL','07','TEL_CODLAM','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0049,STR0049,STR0049,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture      
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'DA4_CODLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra												

	aAdd(aSX3,{	'TEL','08','TEL_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DTLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
				
	aAdd(aSX3,{	'TEL','09','TEL_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0498,STR0498,STR0498,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DESLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEL','10','TEL_CRLV','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0197,STR0197,STR0197,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0198,STR0198,STR0198,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("TA0",M->TEL_CRLV)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEL','11','TEL_DTCRLV','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TEL','12','TEL_CIPP','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0202,STR0202,STR0202,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("TA0",M->TEL_CIPP)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TEL','13','TEL_DTCIPP','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				

	aAdd(aSX3,{	'TEL','14','TEL_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0928,STR0928,STR0928,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TEL_DATAVA < dDATABASE,"2",TEL->TEL_STATUS),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0431,STR0431,STR0431,;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TEL','15','TEL_MOTIVO','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0929,STR0929,STR0929,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0930,STR0930,STR0930,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TEL_DATAVA < dDATABASE,"Licença vencida",TEL->TEL_MOTIVO),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','M->TEL_STATUS == "2"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//-----------------
	// TF0
	//-----------------
	aAdd(aSX3,{ "TF0",Nil,'TF0_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "@!",;//Picture
	            "" ,;//Valid
	            X3_NAOUSADO_USADO,;//Usado
	            " " ,;//Relacao
	            " ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	            "U","N","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
	            " ",;//VldUser
	            " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{	'TF0',Nil,'TF0_TIPO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0160,STR0160,STR0160,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0160,STR0160,STR0160,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'Pertence("123456")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TF0',cOrdemFr,'TF0_TPRECE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0362,STR0362,STR0362,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0363,STR0363,STR0363,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'Pertence("12") .and. SGA280LIMPA("TF0_FORREC","SA1",aLimpa,,,"TF0_FORREC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0715,STR0715,STR0715,;//Box Port.,Box Esp.,Box Ing.
				'','lExterno','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TF0',Nil,'TF0_MENNOT','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0931,STR0931,STR0931,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0931,STR0931,STR0931,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ "TF0",Nil,'TF0_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0130,STR0130,STR0130,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0130,STR0130,STR0130,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "@!",; //Picture
	            "" ,; //Valid
	            X3_NAOALTERA_USADO,; //Usado
	            'GETSXENUM("TF0","TF0_CODCOM")' ,;//Relacao
	            " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	            "U","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",;//VldUser
	            " "," "," ",; //Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     }) //PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF0",Nil,'TF0_CODRES',"C",TAMSX3("B1_COD")[1],TAMSX3("B1_COD")[2],;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0779,STR0779,STR0779,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0779,STR0779,STR0779,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "@!",;//Picture
	            'ExistCpo("SB1",M->TF0_CODRES) .And. SGAA750RES(M->TF0_CODRES)' ,;//Valid
	            X3_NAOALTERA_USADO,;//Usado
	            '' ,;//Relacao
	            "SB1",1,X3_OBRIGAT_RESERV," ","S",; //F3,Nivel,Reserv,Check,Trigger
	            "U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",;//VldUser
	            " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{	"TF0",Nil,'TF0_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0083,STR0083,STR0083,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0084,STR0084,STR0084,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				"NGSEEK('SB1',M->TF0_CODRES,01,'SB1->B1_DESC')",;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','SB1->(VDISP(TF0->TF0_CODRES,"SB1->B1_DESC"))','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	cInRelac := "NGRETSX3BOX('TAX_ESTADO',TAX->TAX_ESTADO)"
	aAdd(aSX3, {'TF0',Nil,'TF0_DESEST','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0366,STR0366,STR0366,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0367,STR0367,STR0367,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TAX->(VDISP(TF0->TF0_CODRES,"'+cInRelac+'"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
									
	aAdd(aSX3,{ "TF0",Nil,'TF0_DTCOMP',"D",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0131,STR0131,STR0131,; //Desc. Port.,Desc.Esp.,Desc.Ing.
	            "99/99/99",;//Picture
	            'M->TF0_DTCOMP <= dDataBase' ,;//Valid
	            X3_NAOALTERA_USADO,;//Usado
	            "IF(INCLUI,dDataBase,M->TF0_DTCOMP)" ,;//Relacao
	            " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	            "U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",; //VldUser
	            " "," "," ",; //Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder		

	aAdd(aSX3,{ "TF0",Nil,'TF0_HRCOMP',"C",5,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0132,STR0132,STR0132,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0133,STR0133,STR0133,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "99:99",;//Picture
	            'VALHORA(M->TF0_HRCOMP) .AND. M->TF0_HRCOMP <= Substr(Time(),1,5)' ,;//Valid
	            X3_NAOALTERA_USADO,;//Usado
	            "IF(INCLUI,Substr(Time(),1,5),M->TF0_HRCOMP)" ,;//Relacao
	            " ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	            "U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",;//VldUser
	            " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder	

	aAdd(aSX3,{ "TF0",Nil,'TF0_NUMMTR',"C",15,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0039,STR0039,STR0039,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0039,STR0039,STR0039,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "@!",;//Picture
	            'SGAExistMTR()' ,;//Valid
	            X3_EMUSO_USADO,;//Usado
	            '' ,;//Relacao
	            " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	            "U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",;  //VldUser
	            " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	            " ","TF0->TF0_STATUS = '1'"," "," ","1"     }) //PictVar,When,Ini BRW,GRP SXG,Folder					

	aAdd(aSX3,{ "TF0",Nil,'TF0_PESOTO',"N",9,2,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	            STR0135,STR0135,STR0135,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	            STR0135,STR0135,STR0135,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	            "@E 999,999.99",;//Picture
	            'NAOVAZIO()' ,;//Valid
	            X3_EMUSO_USADO,;//Usado
	            '' ,;//Relacao
	            " ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	            "U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	            " ",; //VldUser
	            " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	            " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder	

	aAdd(aSX3,{ "TF0",Nil,'TF0_UNIDAD',"C",2,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0136,STR0136,STR0136,;//Tit. Port.,Tit.Esp.,Tit.Ing.  ## "Measure Unit"
	              STR0137,STR0137,STR0137,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Unidade de Medida"
	              "@!",;//Picture
	              '' ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              '' ,;//Relacao
	              " ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "U","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder	
	              
	aAdd(aSX3,{ "TF0",Nil,'TF0_PESOBA',"N",9,2,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0138,STR0138,STR0138,;//Tit. Port.,Tit.Esp.,Tit.Ing.  ##"Peso Balan"
	              STR0139,STR0139,STR0139,; //Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Peso Balanca"
	              "@E 999,999.99",; //Picture
	              'NAOVAZIO()' ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              '' ,; //Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "U","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " ","INCLUI .OR. TF0->TF0_STATUS = '1'"," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder	

	cCombo := "1=Tonelada;2=Quilo;3=Metro Cúbico"
	aAdd(aSX3,{  "TF0",Nil,'TF0_UNIBAL',"C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0140,STR0140,STR0140,; //Tit. Port.,Tit.Esp.,Tit.Ing.  ##"Unid. Balan."
	              STR0141,STR0141,STR0141,; //Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Unidade da Balança"
	              "@!",; //Picture
	              'Pertence("123")' ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              "IF(INCLUI,'1',TF0->TF0_UNIBAL)" ,; //Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R",X3_X3OBRIG,; //Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
	              " ","INCLUI .OR. TF0->TF0_STATUS = '1'"," "," ","1"     }) //PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF0",Nil,'TF0_STATUS',"C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0090,STR0090,STR0090,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0090,STR0090,STR0090,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",; //Picture
	              'Pertence("123") .And. SGA750STAT()' ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              "IF(INCLUI,'1',TF0->TF0_STATUS)" ,; //Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              STR0968,STR0968,STR0968,; //Box Port.,Box Esp.,Box Ing.
	              " "," "," "," ","1"     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3, {'TF0',Nil,'TF0_ORIGEM','C',03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0368,STR0368,STR0368,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0368,STR0368,STR0368,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'SGAVALMTR("TF0_ORIGEM")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SGAMTR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TF0',Nil,'TF0_DESORI','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0369,STR0369,STR0369,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##'Desc. Orig.'
				STR0371,STR0371,STR0371,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##'Descricao da Origem'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGARELMTR("TF0_ORIGEM")',;//Relacao
				'',1,' À','','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TF0',Nil,'TF0_PROCED','C',03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0856,STR0856,STR0856,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0856,STR0856,STR0856,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'SGAVALMTR("TF0_PROCED")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SGAMTR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TF0',Nil,'TF0_DESPRO','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0373,STR0373,STR0373,; //Tit. Port.,Tit.Esp.,Tit.Ing.  ##'Desc. Proc.' 
				STR0374,STR0374,STR0374,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##'Descricao da Procedência'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGARELMTR("TF0_PROCED")',;//Relacao
				'',1,' À','','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TF0',Nil,'TF0_CODTRA','C',03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0584,STR0584,STR0584,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0584,STR0584,STR0584,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'SGAVALMTR("TF0_CODTRA")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SGAMTR',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TF0',Nil,'TF0_DESTRA','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0376,STR0376,STR0376,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##'Desc. Trat.'
				STR0377,STR0377,STR0377,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##'Descricao do Tratamento'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGARELMTR("TF0_CODTRA")',;//Relacao
				'',1,' À','','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'S','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TF0',Nil,'TF0_CODTIP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0716,STR0716,STR0716,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Cód. Tipo"
				STR0716,STR0716,STR0716,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##"Cód. Tipo"
				'@!',;//Picture
				'ExistCpo("TB7",M->TF0_CODRES+M->TF0_TIPO+M->TF0_CODTIP)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TF0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_DESTIP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
				STR0050,STR0050,STR0050,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Descrição"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'TB6->(VDISP(M->TF0_CODTIP+M->TF0_TIPO,"TB6->TB6_DESCRI"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TF0",Nil,'TF0_EMPGER','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0378,STR0378,STR0378,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##'Emp. Gerado'
				STR0379,STR0379,STR0379,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##'Empresa Geradora'
				'',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'IF(INCLUI,cEmpAnt,TF0->TF0_EMPGER)',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TF0",Nil,'TF0_FILGER','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0380,STR0380,STR0380,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Fil. Gerado'
				STR0381,STR0381,STR0381,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Filial Geradora'
				'',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'IF(INCLUI,cFilAnt,TF0->TF0_FILGER)',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_LICGER','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0390,STR0390,STR0390,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'N. Licenca'
				STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'N. Licenca'
				'@!',;//Picture
				'ExistCpo("TA0",M->TF0_LICGER)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		 		'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_RESPEX','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0391,STR0391,STR0391,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Resp. Exped.'
				STR0392,STR0392,STR0392,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Responsavel Expedicao'
				'9999999999',;//Picture
				'ExistCpo("QAA",M->TF0_RESPEX)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'QAA',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_DTEGER','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0396,STR0396,STR0396,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Data Entrega'
				STR0396,STR0396,STR0396,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Data Entrega'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_CDTRAN','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Transport.'
				STR0398,STR0398,STR0398,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Codigo do Transportador'
				'@!',;//Picture
				'NaoVazio() .And. ExistCpo("SA4",M->TF0_CDTRAN)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SA4',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TF0',Nil,'TF0_NOMTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0972,STR0972,STR0972,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0973,STR0973,STR0973,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_RESPTR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0970,STR0970,STR0970,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0969,STR0969,STR0969,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_CODMOT','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0405,STR0405,STR0405,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0406,STR0406,STR0406,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'NaoVazio() .And. ExistCpo("DA4",M->TF0_CODMOT)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'DA4',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_DTRTRA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0410,STR0410,STR0410,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Data Receb.' 
				STR0410,STR0410,STR0410,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Data Receb.'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TF0',Nil,'TF0_FORREC','C',TAMSX3("A2_COD")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0146,STR0146,STR0146,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0146,STR0146,STR0146,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'SGA750VAL()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SA2',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','001','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_LOJREC','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0920,STR0920,STR0920,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0920,STR0920,STR0920,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','002','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TF0',Nil,'TF0_NOMREC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##'Razão Social'
				STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing.  ##'Razão Social da Industria'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SA2->(VDISP(M->TF0_FORREC+M->TF0_LOJREC,"SA2->A2_NOME"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TF0',Nil,'TF0_ENDREC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0384,STR0384,STR0384,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Logradouro/nº' 
				STR0385,STR0385,STR0385,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Logradouro/número'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SA2->(VDISP(M->TF0_FORREC+M->TF0_LOJREC,"SA2->A2_END"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_CIDREC','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0386,STR0386,STR0386,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Municipio' 
				STR0386,STR0386,STR0386,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Municipio'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SA2->(VDISP(M->TF0_FORREC+M->TF0_LOJREC,"SA2->A2_MUN"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TF0',Nil,'TF0_ESTREC','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0387,STR0387,STR0387,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'UF'
				STR0388,STR0388,STR0388,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Unidade Federativa'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SA2->(VDISP(M->TF0_FORREC+M->TF0_LOJREC,"SA2->A2_EST"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_TELREC','C',18,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0389,STR0389,STR0389,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0389,STR0389,STR0389,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SA2->(VDISP(M->TF0_FORREC+M->TF0_LOJREC,"SA2->A2_TEL"))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_LICREC','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0390,STR0390,STR0390,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'N. Licenca' 
				STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'N. Licenca'
				'@!',;//Picture
				'',;
				X3_EMUSO_USADO,;//Usado
				'TC4->(VDISP(M->TF0_FORREC+M->TF0_LOJREC+M->TF0_CODRES,"TC4->TC4_NUMLIC"))',;//Relacao //
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_RESPRE','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Resp. Receb.' 
				STR0412,STR0412,STR0412,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Responsável Recebimento'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel, Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TF0',Nil,'TF0_CARGRR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0394,STR0394,STR0394,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0413,STR0413,STR0413,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_DTEREC','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0414,STR0414,STR0414,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Data  Entrega' 
				STR0414,STR0414,STR0414,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Data  Entrega'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TF0',Nil,'TF0_CONPAG','C',TAMSX3("C5_CONDPAG")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0415,STR0415,STR0415,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Payment Term' 
				STR0416,STR0416,STR0416,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Condição de Pagamento"
				PesqPict("SC5","C5_CONDPAG"),;//Picture
				'ExistCpo("SE4")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SE4',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_TES','C',TAMSX3("C6_TES")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0417,STR0417,STR0417,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Tipo Saída" 
				STR0418,STR0418,STR0418,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Tipo de Saida do Item'
				PesqPict("SC6","C6_TES"),;//Picture
				'ExistCpo("SF4",M->TF0_TES)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SF4',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_NUM   ','C',TAMSX3("C5_NUM")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0419,STR0419,STR0419,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Num. Pedido' 
				STR0420,STR0420,STR0420,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Numero do Pedido Venda'
				PesqPict("SC5","C5_NUM"),;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TF0',Nil,'TF0_PREVEN','N',TAMSX3("B1_PRV1")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0421,STR0421,STR0421,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Preço Venda" 
				STR0422,STR0422,STR0422,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Preço de Venda"
				PesqPict("SB1","B1_PRV1"),;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGAA750PRV()',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'',"TF0->TF0_STATUS = '1'",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ "TF0",Nil,'TF0_DTALTE',"D",8,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0142,STR0142,STR0142,;          //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Data Altera"
	              STR0142,STR0142,STR0142,;         //Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data Altera"
	              "99/99/99",;                                              //Picture
	              '' ,;                  //Valid
	              X3_NAOUSADO_USADO,;                //Usado
	              "dDataBase" ,;                             //Relacao
	              " ",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "U","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
	              " ",;                             //VldUser
	              " "," "," ",;                    //Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })       //PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF0",Nil,'TF0_HRALTE',"C",5,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0143,STR0143,STR0143,;          //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Hora Altera"
	              STR0143,STR0143,STR0143,;         //Desc. Port.,Desc.Esp.,Desc.Ing.	##"Hora Altera"
	              "99:99",;                                              //Picture
	              '' ,;                  //Valid
	              X3_NAOUSADO_USADO,;                //Usado
	              "Substr(Time(),1,5)" ,;                             //Relacao
	              " ",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "U","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
	              " ",;                             //VldUser
	              " "," "," ",;                    //Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })       //PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{	'TF0',Nil,'TF0_TPDEST','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0160,STR0160,STR0160,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Tp. Destinat." 
				STR0161,STR0161,STR0161,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Tipo Destinatário"
				'@!',;//Picture
				'Pertence("12") .and. SGAVLTP750()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0715,STR0715,STR0715,;//Box Port.,Box Esp.,Box Ing.	##'1=Fornecedor;2=Cliente'
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_FORNNF','C',nTamCod,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0162,STR0162,STR0162,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dest. NF" 
				STR0163,STR0163,STR0163,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Destinatário da NF"
				PesqPict("SA2","A2_COD"),;//Picture
				'SGADEST750()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'FOR',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','001','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_LOJANF','C',nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0164,STR0164,STR0164,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Loja. Dest." 
				STR0165,STR0165,STR0165,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Loja Destinat. da NF"
				PesqPict("SA2","A2_LOJA"),;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','002','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3, {'TF0',Nil,'TF0_NOMDES','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##'Razão Social' 
				STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##'Razão Social da Indústria'
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'SGAREL750(M->TF0_FORNNF+M->TF0_LOJANF,"NOME",M->TF0_TPDEST)',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_MENPAD','C',cTAMC5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0150,STR0150,STR0150,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Mens. Padrao" 
				STR0151,STR0151,STR0151,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Mensagem Padrão"
				'@!',;//Picture
				'Vazio().Or.ExistCpo("SM4")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'SM4',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TF0',Nil,'TF0_ESPEC1','C',nTamEsp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Espécie 1" 
				STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Espécie do Volume tipo 1"
				PesqPict("SC5","C5_ESPECI1"),;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TF0',Nil,'TF0_VOLUM1','N',nTamVol,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0156,STR0156,STR0156,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0157,STR0157,STR0157,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				PesqPict("SC5","C5_VOLUME1"),;//Picture
				'Positivo() .or. Vazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_PESOL','N',nTamPes,nDecPes,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0158,STR0158,STR0158,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Peso Liquido" 
				STR0158,STR0158,STR0158,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Peso Liquido"
				PesqPict("SC5","C5_PESOL"),;//Picture
				'Positivo() .or. Vazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF0',Nil,'TF0_PBRUTO','N',nTamBru,nDecBru,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0159,STR0159,STR0159,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Peso Bruto" 
				STR0159,STR0159,STR0159,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Peso Bruto"
				PesqPict("SC5","C5_PBRUTO"),;//Picture
				'Positivo() .or. Vazio()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','TF0->TF0_STATUS = "1"','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// TF1
	//-----------------
	aAdd(aSX3,{	'TF1',Nil,'TF1_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0038,STR0038,STR0038,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TAX",M->TF1_CODRES)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_CODPOL','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0602,STR0602,STR0602,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0602,STR0602,STR0602,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TEG",M->TF1_CODPOL)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TEG',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

 	aAdd(aSX3,{	'TF1',Nil,'TF1_DESPOL','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0498,STR0498,STR0498,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0498,STR0498,STR0498,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TEG->(VDISP(TF1->TF1_CODPOL,"TEG->TEG_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TEG->(VDISP(TF1->TF1_CODPOL,"TEG->TEG_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra           

	aAdd(aSX3,{	'TF1',Nil,'TF1_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0074,STR0074,STR0074,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_COEFIC','N',8,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0717,STR0717,STR0717,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0717,STR0717,STR0717,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 9999.999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TF1',Nil,'TF1_UNIDAD','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0604,STR0604,STR0604,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0604,STR0604,STR0604,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SAH',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'ExistCpo("SAH",M->TF1_UNIDAD)',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_METODO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0605,STR0605,STR0605,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0605,STR0605,STR0605,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0606,;//Box Port.
					STR0606,;//Box Esp.
					STR0606,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_IDMETO','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0607,STR0607,STR0607,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0607,STR0607,STR0607,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TA0",M->TF1_IDMETO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_CONSIG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0608,STR0608,STR0608,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0608,STR0608,STR0608,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0171,;//Box Port.
					STR0171,;//Box Esp.
					STR0171,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF1',Nil,'TF1_JUSSIG','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0609,STR0609,STR0609,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0609,STR0609,STR0609,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// TF2
	//-----------------
	aAdd(aSX3,{	'TF2',Nil,'TF2_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF2',Nil,'TF2_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0038,STR0038,STR0038,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'ExistCpo("TAX",M->TF2_CODRES)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF2',Nil,'TF2_ANO','C',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0581,STR0581,STR0581,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0581,STR0581,STR0581,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'9999',;//Picture
					'NaoVazio() .and. Positivo(Val(M->TF2_ANO))',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF2',Nil,'TF2_EFICIE','N',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0718,STR0718,STR0718,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0718,STR0718,STR0718,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra     

	aAdd(aSX3,{	'TF2',Nil,'TF2_TIPMON','C',100,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0719,STR0719,STR0719,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0719,STR0719,STR0719,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'NaoVazio()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// TF3
	//-----------------
	aAdd(aSX3,{ "TF3",Nil,'TF3_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              	STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              	"@!",; //Picture
	              	"" ,;//Valid
	              	X3_NAOUSADO_USADO,;//Usado
	              	" " ,; //Relacao
	              	" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	              	"U","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	              	" ",;//VldUser
	              	" "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              	" "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF3",Nil,'TF3_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0130,STR0130,STR0130,;//Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cod Composi."
					STR0130,STR0130,STR0130,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Cod Composi."
					"@!",;//Picture
					"" ,; //Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"U","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;  //Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder


	aAdd(aSX3,{	'TF3',Nil,'TF3_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cód. FMR" 
					STR0073,STR0073,STR0073,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// TF4
	//-----------------
	aAdd(aSX3,{ "TF4",Nil,'TF4_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					"U","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF4",Nil,'TF4_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0130,STR0130,STR0130,;//Tit. Port.,Tit.Esp.,Tit.Ing.
					STR0130,STR0130,STR0130,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,; //Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					"U","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder
	
	cComboBox := "1=Caminhão;2=Cavalo;3=Carreta"
	aAdd(aSX3,{ "TF4",Nil,'TF4_TIPVEI',"C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0178,STR0178,STR0178,;//Tit. Port.,Tit.Esp.,Tit.Ing.
					STR0178,STR0178,STR0178,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"Pertence('123') .And. SGAVALTF4()" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					"U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					cCombobox,cComboBox,cComboBox,;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder


	aAdd(aSX3,{ "TF4",Nil,'TF4_PLACA',"C",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0179,STR0179,STR0179,;//Tit. Port.,Tit.Esp.,Tit.Ing.
					STR0180,STR0180,STR0180,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"SGAVALTF4()" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					"TELTF0",1,X3_OBRIGAT_RESERV," ","S",; //F3,Nivel,Reserv,Check,Trigger
					"U","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","SGATF4WHEN()"," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TF4",Nil,'TF4_NOMVEI',"C",30,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0181,STR0181,STR0181,;//Tit. Port.,Tit.Esp.,Tit.Ing.
					STR0181,STR0181,STR0181,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"@!",;//Picture
					"" ,; //Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("DA3",TF4->TF4_PLACA,3,"DA3->DA3_DESC")' ,;//Relacao
					"",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					"U","S","V","V",,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","",''," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder
	
	//---------------
	// TF5
	//---------------	
	aAdd(aSX3,{	'TF5',Nil,'TF5_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cód. FMR" 
					STR0073,STR0073,STR0073,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##Código da FMR"
					'@!',;//Picture
					'ExistChav("TF5",M->TF5_CODFMR) .and. FreeForUse("TF5")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TF5","TF5_CODFMR"),TF5->TF5_CODFMR)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Data" 
					STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da FMR"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,dDataBase,TF5->A8_DATA)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0955,STR0955,STR0955,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Departamento" 
					STR0966,STR0966,STR0966,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Departamento da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SGATAF',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_DESDEP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0077,STR0077,STR0077,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Desc. Depto." 
					STR0967,STR0967,STR0967,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. do Departamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TAF",TF5->TF5_DEPTO,8,"TAF->TAF_NOMNIV")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TAF",TF5->TF5_DEPTO,8,"TAF->TAF_NOMNIV")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF5',Nil,'TF5_CODPNT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0079,STR0079,STR0079,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Ponto Coleta" 
					STR0069,STR0069,STR0069,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Ponto"
					'@!',;//Picture
					'ExistCpo("TF7",M->TF5_DEPTO+M->TF5_CODPNT)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TF7',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!Empty(M->TF5_DEPTO)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0080,STR0080,STR0080,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Desc. Ponto" 
					STR0081,STR0081,STR0081,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TF7->(VDISP(TF5->TF5_DEPTO+TF5->TF5_CODPNT,"TF7->TF7_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TF7->(VDISP(TF5->TF5_DEPTO+TF5->TF5_CODPNT,"TF7->TF7_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0871,STR0871,STR0871,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Resíduo" 
					STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SB1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0867,STR0867,STR0867,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Desc. Resid.", 
					STR0868,STR0868,STR0868,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. de Residuo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(M->TF5_CODRES,"SB1->B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF5->TF5_CODRES,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF5',Nil,'TF5_RESPON','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Responsável" 
					STR0086,STR0086,STR0086,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Responsável pela FMR"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'IF(INCLUI,Substr(cUsuario,7,13),TF5->TF5_RESPON)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_NOMRES','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Nome Resp." 
					STR0088,STR0088,STR0088,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Nome do Responsável"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TF5_RESPON)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TF5->TF5_RESPON)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_ORDPRO','C',nTamSC2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0964,STR0964,STR0964,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Ord Produção" 
					STR0965,STR0965,STR0965,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Ordem de Produção"
					'@!',;//Picture
					'ExistCpo("SC2",M->TF5_ORDPRO)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SC2',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF5',Nil,'TF5_OBSERV','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Observação" 
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Observação"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Status" 
					STR0091,STR0091,STR0091,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Status da FMR"
					'@!',;//Picture
					'Pertence("1234567") .and. SG510VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"1",TF5->TF5_STATUS)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0962,;//Box Port.	##'1=Ponto de Coleta;2=Area de Pesagem;3=Armazem;4=Não Conforme;5=Cancelada;6=Reaberta'
					STR0962,;//Box Esp.	##'1=Ponto de Coleta;2=Area de Pesagem;3=Armazem;4=Não Conforme;5=Cancelada;6=Reaberta'
					STR0962,;//Box Ing.	##'1=Ponto de Coleta;2=Area de Pesagem;3=Armazem;4=Não Conforme;5=Cancelada;6=Reaberta'
					'','!lFabrica .and. Altera','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_LIBRES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0963,STR0963,STR0963,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Lib Restric?" 
					STR0093,STR0093,STR0093,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Lib. C/ Restrições?"
					'@!',;//Picture
					'If(M->TF5_STATUS=="4",Pertence("12"),)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0171,STR0171,STR0171,;//Box Port.,Box Esp.,Box Ing.	##'1=Sim;2=Nao'
					'','!lFabrica .and. M->TF5_STATUS == "4"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF5',Nil,'TF5_DESCNC','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição NC" 
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. Não Conformidade"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!lFabrica .and. M->TF5_STATUS == "4"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_FNC','C',nTamQI2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0030,STR0030,STR0030,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cód. FNC" 
					STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código FNC"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF5',Nil,'TF5_CODOCO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0029,STR0029,STR0029,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Ocorrência" 
					STR0096,STR0096,STR0096,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código Ocorrência"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//-----------------
	// TF6 - RESP. FMR
	//-----------------	
	aAdd(aSX3,{	'TF6',Nil,'TF6_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Filial" 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF6',Nil,'TF6_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cod. FMR" 
					STR0073,STR0073,STR0073,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF6',Nil,'TF6_MAT','C',nTamQAA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Usuário" 
					STR0117,STR0117,STR0117,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Codigo do Usuário"
					'@!',;//Picture
					'ExistCpo("QAA",M->TF6_MAT)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'QAA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF6',Nil,'TF6_NOME','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0118,STR0118,STR0118,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Nome Usuário" 
					STR0119,STR0119,STR0119,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Nome do Usuário"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'QAA->(VDISP(TF6->TF6_MAT,"QAA->QAA_NOME"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','QAA->(VDISP(TF6->TF6_MAT,"QAA->QAA_NOME"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//---------------
	//ºTF7 - PT COLETAº
	//---------------	
	aAdd(aSX3,{	'TF7',Nil,'TF7_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Filial" 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF7',Nil,'TF7_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0955,STR0955,STR0955,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Departamento" 
					STR0955,STR0955,STR0955,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Departamento"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TF7',Nil,'TF7_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Código" 
					STR0069,STR0069,STR0069,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGA490WHEN()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF7',Nil,'TF7_DESCRI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
					STR0070,STR0070,STR0070,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Descrição do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF7',Nil,'TF7_BITMAP','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0071,STR0071,STR0071,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0072,STR0072,STR0072,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_BITMAP_USADO,;//Usado
					'',;//Relacao
					'',1,X3_BITMAP_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//---------------
	//ºTF8 - ACOND FMRº
	//---------------	
	aAdd(aSX3,{	'TF8',Nil,'TF8_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0099,STR0099,STR0099,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510SEQ()',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF8',Nil,'TF8_ACONDI','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0100,STR0100,STR0100,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0100,STR0100,STR0100,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'SG510ACTRB(.T.)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TB6COL',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!lFabrica','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF8',Nil,'TF8_DESCAC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0101,STR0101,STR0101,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Desc. Acond." 
					STR0102,STR0102,STR0102,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. Acondicionamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TB6->(VDISP(TF8->TF8_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TB6->(VDISP(TF8->TF8_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_COLET','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0103,STR0103,STR0103,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0103,STR0103,STR0103,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'SG510COLTRB(.T.)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TF8COL',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_DESCCO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0105,STR0105,STR0105,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Desc. Coletor" 
					STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Descrição Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TF8->TF8_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF8->TF8_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF8',Nil,'TF8_UNICOL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0108,STR0108,STR0108,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Unid Coletor" 
					STR0110,STR0110,STR0110,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Unidade do Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TF8->TF8_COLET,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF8->TF8_COLET,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_PESO','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0112,STR0112,STR0112,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','lPeso','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF8',Nil,'TF8_UNIRES','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0114,STR0114,STR0114,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0115,STR0115,STR0115,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TF5->TF5_CODRES,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF5->TF5_CODRES,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF8',Nil,'TF8_ORIGEM','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0368,STR0368,STR0368,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0971,STR0971,STR0971,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12345")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0932,;//Box Port.
					STR0932,;//Box Esp.
					STR0932,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//---------------
	//ºTF9 - HIST FMR º
	//---------------	
	aAdd(aSX3,{	'TF9',Nil,'TF9_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0781,STR0781,STR0781,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TF9',Nil,'TF9_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TF9',Nil,'TF9_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TF9',Nil,'TF9_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0955,STR0955,STR0955,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0966,STR0966,STR0966,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SGATAF',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_DESDEP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0077,STR0077,STR0077,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0967,STR0967,STR0967,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TAF",TF9->TF9_DEPTO,8,"TAF->TAF_NOMNIV")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TAF",TF9->TF9_DEPTO,8,"TAF->TAF_NOMNIV")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_CODPNT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0079,STR0079,STR0079,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0124,STR0124,STR0124,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TF7',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0080,STR0080,STR0080,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0080,STR0080,STR0080,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TF7->(VDISP(TF9->TF9_DEPTO+TF9->TF9_CODPNT,"TF7->TF7_DESCRI"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TF7->(VDISP(TF9->TF9_DEPTO+TF9->TF9_CODPNT,"TF7->TF7_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF9',Nil,'TF9_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SB1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0867,STR0867,STR0867,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0868,STR0868,STR0868,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(M->TF9_CODRES,"SB1->B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF9->TF9_CODRES,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF9',Nil,'TF9_RESPON','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0086,STR0086,STR0086,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_NOMRES','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0088,STR0088,STR0088,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TF9_RESPON)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TF9->TF9_RESPON)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_ORDPRO','C',nTamSC2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0964,STR0964,STR0964,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0965,STR0965,STR0965,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SC2',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF9',Nil,'TF9_OBSERV','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0091,STR0091,STR0091,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0962,;//Box Port.
					STR0962,;//Box Esp.
					STR0962,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_LIBRES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0963,STR0963,STR0963,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0093,STR0093,STR0093,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0679,STR0679,STR0679,;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF9',Nil,'TF9_DESCNC','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TF9',Nil,'TF9_USUALT','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0126,STR0126,STR0126,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0127,STR0127,STR0127,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_NOMUSU','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0118,STR0118,STR0118,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0129,STR0129,STR0129,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TF9_USUALT)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TF9->TF9_USUALT)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TF9',Nil,'TF9_FNC','C',nTamQI2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0030,STR0030,STR0030,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TF9',Nil,'TF9_CODOCO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0029,STR0029,STR0029,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0096,STR0096,STR0096,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
	//---------------
	//ºTFA - HIST ACONº
	//---------------	
	aAdd(aSX3,{	'TFA',Nil,'TFA_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFA',Nil,'TFA_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0781,STR0781,STR0781,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TFA',Nil,'TFA_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TFA',Nil,'TFA_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TFA',Nil,'TFA_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0099,STR0099,STR0099,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFA',Nil,'TFA_ACONDI','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0100,STR0100,STR0100,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0100,STR0100,STR0100,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFA',Nil,'TFA_DESCAC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0101,STR0101,STR0101,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0102,STR0102,STR0102,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TB6->(VDISP(TFA->TFA_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TB6->(VDISP(TFA->TFA_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFA',Nil,'TFA_COLET','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0103,STR0103,STR0103,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0104,STR0104,STR0104,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFA',Nil,'TFA_DESCCO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0105,STR0105,STR0105,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TFA->TFA_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TFA->V_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFA',Nil,'TFA_UNICOL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0108,STR0108,STR0108,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0110,STR0110,STR0110,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TFA->TFA_COLET,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TFA->TFA_COLET,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFA',Nil,'TFA_PESO','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0112,STR0112,STR0112,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@E 999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFA',Nil,'TFA_UNIRES','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0113,STR0113,STR0113,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0115,STR0115,STR0115,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TF9->TF9_CODRES,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TF9->TF9_CODRES,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFA',Nil,'TFA_ORIGEM','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0368,STR0368,STR0368,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0933,STR0933,STR0933,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'Pertence("12345")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0932,;//Box Port.
					STR0932,;//Box Esp.
					STR0932,;//Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//---------------
	//ºTFB - HIST RESPº
	//---------------
	aAdd(aSX3,{	'TFB',Nil,'TFB_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFB',Nil,'TFB_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0781,STR0781,STR0781,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFB',Nil,'TFB_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFB',Nil,'TFB_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder                                           
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TFB',Nil,'TFB_MAT','C',nTamQAA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0117,STR0117,STR0117,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'QAA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFB',Nil,'TFB_NOME','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0128,STR0128,STR0128,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0128,STR0128,STR0128,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'QAA->(VDISP(TFB->TFB_MAT,"QAA->QAA_NOME"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','QAA->(VDISP(TFB->TFB_MAT,"QAA->QAA_NOME"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '  }) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	//-----------------
	// TFC 
	//-----------------
	aAdd(aSX3,{ 'TFC',,'TFC_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	                STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	                STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	                "@!",;//Picture
	                "" ,;//Valid
	                X3_NAOUSADO_USADO,;//Usado
	                " " ,;//Relacao
	                " ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
	                "S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
	                " ",;//VldUser
	                " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	                " "," "," "," "," "   })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TFC',,'TFC_CODIBA',"C",10,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	                STR0905,STR0905,STR0905,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	                STR0905,STR0905,STR0905,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	                "@!",;//Picture
	                "ExistChav('TFC',M->TFC_CODIBA)" ,;//Valid
	                X3_NAOALTERA_USADO,;//Usado
	                "GetSXENum('TFC','TFC_CODIBA')" ,;//Relacao
	                " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	                "S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
	                " ",;//VldUser
	                " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	                " "," "," "," "," "   })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TFC',,'TFC_IBAMA',"C",10,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0786,STR0786,STR0786,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0787,STR0787,STR0787,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "ExistChav('TFC',M->TFC_IBAMA)" ,;//Valid
	              X3_NAOALTERA_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",; //Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TFC',,'TFC_DESCRI',"C",150,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0902,STR0902,STR0902,;//Tit. Port.,Tit.Esp.,Tit.Ing.
	              STR0917,STR0917,STR0917,;//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;//Picture
	              "" ,;//Valid
	              X3_EMUSO_USADO,;//Usado
	              " " ,;//Relacao
	              " ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
	              " ",;//VldUser
	              " "," "," ",;//Box Port.,Box Esp.,Box Ing.
	              " "," "," "," "," "     })//PictVar,When,Ini BRW,GRP SXG,Folder
	//-----------------
	// TFD 
	//-----------------
	aAdd(aSX3,{'TFD','01','TFD_FILIAL','C',02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.	##"Filial" 
				STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Filial do Sistema"
				"@!",;//Picture
				'' ,;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'' ,;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
				'',;//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{'TFD','02','TFD_PLACA','C',08,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0179,STR0179,STR0179,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Placa" 
				STR0878,STR0878,STR0878,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Placa do Caminhão"
				"@!",;//Picture
				'EXISTCHAV("TFD",M->TFD_PLACA+M->TFD_TRANSP)' ,; //Valid
				X3_NAOALTERA_USADO,;//Usado
				'' ,;//Relacao
				'TFDTF0',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
				'',;//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','03','TFD_CAVALO','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0959,STR0959,STR0959,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Cavalo" 
				STR0978,STR0978,STR0978,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Cavalo."
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','04','TFD_NOMCAV','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
				STR0985,STR0985,STR0985,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Descrição do Cavalo"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','05','TFD_TRANSP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Transport." 
				STR0882,STR0882,STR0882,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Transportadora"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'DA4_COD',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','06','TFD_NOMTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0927,STR0927,STR0927,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Razao" 
				STR0973,STR0973,STR0973,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Razão Social Transport."
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'cA4_NOME',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','cA4_NOME','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','07','TFD_CODLAM','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Licença" 
				STR0049,STR0049,STR0049,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código Licença Ambiental"
				'@!',;//Picture      
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'DA4_CODLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra												

	aAdd(aSX3,{	'TFD','08','TFD_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade"
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DTLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
				
	aAdd(aSX3,{	'TFD','09','TFD_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
				STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. Licença Ambiental"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DESLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','10','TFD_CRLV','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0197,STR0197,STR0197,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"CRLV" 
				STR0198,STR0198,STR0198,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código CRLV"
				'@!',;//Picture
				'ExistCpo("TA0",M->TFD_CRLV)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','11','TFD_DTCRLV','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade"
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TFD','12','TFD_CIPP','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"CIPP" 
				STR0202,STR0202,STR0202,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código CIPP"
				'@!',;//Picture
				'ExistCpo("TA0",M->TFD_CIPP)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','13','TFD_DTCIPP','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade" 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFD','14','TFD_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Status" 
				STR0986,STR0986,STR0986,;//Desc. Port.,Desc.Esp.,Desc.Ing.	"Status do Cavalo"
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TFD_DATAVA < dDATABASE,"2",TFD->TFD_STATUS),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0204,STR0204,STR0204,;//Box Port.,Box Esp.,Box Ing.	##'1=Ativo;2=Inativo'
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TFD','15','TFD_MOTIVO','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0929,STR0929,STR0929,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Motivo Inat." 
				STR0930,STR0930,STR0930,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Motivo da Inatividade"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TFD_DATAVA < dDATABASE,"Licença vencida",TFD->TFD_MOTIVO),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','M->TFD_STATUS == "2" .AND. SGA140WH()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	// TFE 
	//-----------------
	aAdd(aSX3,{'TFE','01','TFE_FILIAL','C',02,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0058,STR0058,STR0058,;//Tit. Port.,Tit.Esp.,Tit.Ing.	##"Filial" 
				STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Filial do Sistema"
				"@!",;                                                                                  //Picture
				'' ,;                                                                                   //Valid
				X3_NAOUSADO_USADO,;                                                               //Usado
				'' ,;                                                                  //Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;                         //F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",'',;                                                  //Propri,Browse,Visual,Context,Obrigat
				'',;                                           //VldUser
				'','','',;                                                                   //Box Port.,Box Esp.,Box Ing.
				'','','','','',;                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{'TFE','02','TFE_PLACA','C',08,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0179,STR0179,STR0179,;//Tit. Port.,Tit.Esp.,Tit.Ing.	##"Placa" 
				STR0878,STR0878,STR0878,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Placa do Caminhão"
				"@!",;                                                                                  //Picture
				'EXISTCHAV("TFE",M->TFE_PLACA+M->TFE_TRANSP)' ,;                                           //Valid
				X3_NAOALTERA_USADO,;                                                               //Usado
				'' ,;                                                                  //Relacao
				'TFETF0',1,X3_OBRIGAT_RESERV,'','',;                         //F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",'',;                                                  //Propri,Browse,Visual,Context,Obrigat
				'',;                                           //VldUser
				'','','',;                                                                   //Box Port.,Box Esp.,Box Ing.
				'','','','','',;                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','03','TFE_CARRET','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0960,STR0960,STR0960,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Carreta" 
				STR0987,STR0987,STR0987,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código da Carreta"
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','04','TFE_NOMCAR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
				STR0988,STR0988,STR0988,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Descrição da Carreta"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','05','TFE_TRANSP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//"Transport." 
				STR0882,STR0882,STR0882,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código do Transportadora"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'DA4_COD',;//Relacao
				'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','06','TFE_NOMTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0927,STR0927,STR0927,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Razão" 
				STR0973,STR0973,STR0973,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Razão Social Transport."
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'cA4_NOME',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','cA4_NOME','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','07','TFE_CODLAM','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Licença" 
				STR0049,STR0049,STR0049,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código Licença Ambiental"
				'@!',;//Picture      
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'DA4_CODLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra												

	aAdd(aSX3,{	'TFE','08','TFE_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade" 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DTLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
				
	aAdd(aSX3,{	'TFE','09','TFE_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Descrição" 
				STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Desc. Licença Ambiental"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'cA4_DESLAM',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','10','TFE_CRLV','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0197,STR0197,STR0197,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"CRLV" 
				STR0198,STR0198,STR0198,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código CRLV"
				'@!',;//Picture
				'ExistCpo("TA0",M->TFE_CRLV)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','11','TFE_DTCRLV','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade" 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TFE','12','TFE_CIPP','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"CIPP" 
				STR0202,STR0202,STR0202,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Código CIPP"
				'@!',;//Picture
				'ExistCpo("TA0",M->TFE_CIPP)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','13','TFE_DTCIPP','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Dt. Validade" 
				STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Data da Validade"
				'99/99/9999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TFE','14','TFE_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Status" 
				STR0989,STR0989,STR0989,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Status da Carreta"
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TFE_DATAVA < dDATABASE,"2",TFE->TFE_STATUS),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0190,STR0190,STR0190,;//Box Port.,Box Esp.,Box Ing.	## '1=Ativa;2=Inativa'
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TFE','15','TFE_MOTIVO','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0929,STR0929,STR0929,; //Tit. Port.,Tit.Esp.,Tit.Ing.	##"Motivo Inat." 
				STR0930,STR0930,STR0930,;//Desc. Port.,Desc.Esp.,Desc.Ing.	##"Motivo da Inatividade"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!Inclui,IIF(M->TFE_DATAVA < dDATABASE,"Licença vencida",TFE->TFE_MOTIVO),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','M->TFE_STATUS == "2"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	//ºPREPARANDO SX7 º
	//----------------- 
	aAdd(aSX7,{'TEK_CODRES'	,'001' ,'SB1->B1_DESC' 									,'TEK_DESCRE' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TEK_CODRES'				,'' ,'S'})
	aAdd(aSX7,{'TEK_FORNEC'	,'001' ,'SA2->A2_NOME' 									,'TEK_DESFOR' ,'P' ,'S' ,'SA2' ,1 ,'xFilial("SA2")+M->TEK_FORNEC'				,'' ,'S'})
	aAdd(aSX7,{'TEL_CRLV'	,'001' ,'TA0->TA0_DTVENC'								,'TEL_DTCRLV' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TEL_CRLV'					,'' ,'S'})
	aAdd(aSX7,{'TEL_CIPP'	,'001' ,'TA0->TA0_DTVENC'								,'TEL_DTCIPP' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TEL_CIPP'					,'' ,'S'}) 
	aAdd(aSX7,{'TEL_PLACA'	,'001' ,'DA3->DA3_COD'									,'TEL_CODCAM' ,'P' ,'S' ,'DA3' ,3 ,'xFilial("DA3")+M->TEL_PLACA'				,'' ,'S'})
	aAdd(aSX7,{'TEL_PLACA'  ,'002' ,'DA3->DA3_DESC'									,'TEL_NOMCAM' ,'P' ,'S' ,'DA3' ,3 ,'xFilial("DA3")+M->TEL_PLACA'				,'' ,'S'})	
	aAdd(aSX7,{'TF0_CODRES' ,'001' ,'SB1->B1_DESC'									,'TF0_DESCRE' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF0_CODRES' 				,'' ,'U'})
	aAdd(aSX7,{'TF0_CODRES' ,'002' ,'SB1->B1_UM'									,'TF0_UNIDAD' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF0_CODRES' 				,'' ,'U'})
	aAdd(aSx7,{"TF0_CODRES" ,"003" ,"NGRETSX3BOX('TAX_ESTADO',TAX->TAX_ESTADO)"		,"TF0_DESEST" ,"P" ,"S" ,"TAX" ,1 ,'xFilial("TAX")+M->TF0_CODRES' 				,"" ,"S"})
	aAdd(aSx7,{"TF0_RESPEX" ,"001" ,"QAA->QAA_NOME"									,"TF0_NMREEX" ,"P" ,"S" ,"QAA" ,1 ,'xFilial("QAA")+M->TF0_RESPEX' 				,"" ,"S"})
	aAdd(aSx7,{"TF0_RESPEX" ,"002" ,"NGSEEK('QAC',QAA->QAA_CODFUN,1,'QAC_DESC')"	,"TF0_CARGRE" ,"P" ,"S" ,"QAA" ,1 ,'xFilial("QAA")+M->TF0_RESPEX' 				,"" ,"S"})
	aAdd(aSx7,{"TF0_CDTRAN" ,"001" ,"SA4->A4_NOME"				   					,"TF0_NOMTRA" ,"P" ,"S" ,"SA4" ,1 ,'xFilial("SA4")+M->TF0_CDTRAN' 				,"" ,"S"})
	aAdd(aSx7,{"TF0_CODMOT" ,"001" ,"DA4->DA4_NOME"				  					,"TF0_NOMMOT" ,"P" ,"S" ,"DA4" ,1 ,'xFilial("DA4")+M->TF0_CODMOT'				,"" ,"S"})	
	aAdd(aSx7,{"TF0_ORIGEM" ,"001" ,"SGARELMTR('TF0_ORIGEM')"						,"TF0_DESORI" ,"P" ,"N" ,""	   ,0 ,""											,"" ,"S"})		
	aAdd(aSx7,{"TF0_PROCED" ,"001" ,"SGARELMTR('TF0_PROCED')"	   					,"TF0_DESPRO" ,"P" ,"N" ,""	   ,0 ,""											,"" ,"S"})		
	aAdd(aSx7,{"TF0_CODTRA" ,"001" ,"SGARELMTR('TF0_CODTRA')"	 					,"TF0_DESTRA" ,"P" ,"N" ,""	   ,0 ,""											,"" ,"S"})
	aAdd(aSX7,{"TF0_CODTIP" ,"001" ,"TB6->TB6_DESCRI"								,"TF0_DESTIP" ,"P" ,"S" ,"TB6" ,1 ,"xFilial('TB6')+M->TF0_CODTIP+M->TF0_TIPO"	,"" ,"S"})
	aAdd(aSX7,{'TF1_CODPOL'	,'001' ,'TEG->TEG_DESCRI'			  					,'TF1_DESPOL' ,'P' ,'S' ,'TEG' ,1 ,'xFilial("TEG")+M->TF1_CODPOL'				,'' ,'S'})
	aAdd(aSX7,{'TF4_PLACA'	,'001' ,'DA3->DA3_DESC'				  					,'TF4_NOMVEI' ,'P', 'S' ,'DA3' ,3 ,'xFilial("DA3")+M->TF4_PLACA'				,'' ,'U'})
	aAdd(aSX7,{'TF5_CODRES'	,'001' ,'SB1->B1_DESC'				   					,'TF5_DESCRE' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF5_CODRES'				,'' ,'S'})
	aAdd(aSX7,{'TF5_DEPTO' 	,'001' ,'TAF->TAF_NOMNIV'			   					,'TF5_DESDEP' ,'P' ,'S' ,'TAF' ,8 ,'xFilial("TAF")+M->TF5_DEPTO'				,'' ,'S'})
	aAdd(aSX7,{'TF5_CODPNT'	,'001' ,'TF7->TF7_DESCRI'			  					,'TF5_DESCRI' ,'P' ,'S' ,'TF7' ,1 ,'xFilial("TF7")+M->TF5_DEPTO+M->TF5_CODPNT'	,'' ,'S'})
	aAdd(aSX7,{'TF6_MAT'	,'001' ,'QAA->QAA_NOME'				   					,'TF6_NOME'	  ,'P' ,'S' ,'QAA' ,1 ,'xFilial("QAA")+M->TF6_MAT'					,'' ,'S'})
	aAdd(aSX7,{'TF8_ACONDI'	,'001' ,'SUBSTR(TB6->TB6_DESCRI,1,30)' 					,'TF8_DESCAC' ,'P' ,'S' ,'TB6' ,1 ,'xFilial("TB6")+M->TF8_ACONDI'				,'' ,'S'})
	aAdd(aSX7,{'TF8_COLET'	,'001' ,'SUBSTR(SB1->B1_DESC,1,30)'	   					,'TF8_DESCCO' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF8_COLET'				,'' ,'S'})
	aAdd(aSX7,{'TF8_COLET'	,'002' ,'SB1->B1_UM'				 					,'TF8_UNICOL' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF8_COLET'				,'' ,'S'})
	aAdd(aSX7,{'TF8_COLET'	,'003' ,'SB1->B1_UM'				 					,'TF8_UNIRES' ,'P' ,'S' ,'SB1' ,1 ,'xFilial("SB1")+M->TF5_CODRES'				,'' ,'S'})
	aAdd(aSX7,{'TFD_CRLV'  	,'001' ,'TA0->TA0_DTVENC' 			 					,'TFD_DTCRLV' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TFD_CRLV' 				,'' ,'S'})
	aAdd(aSX7,{'TFD_CIPP'  	,'001' ,'TA0->TA0_DTVENC' 			   					,'TFD_DTCIPP' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TFD_CIPP' 				,'' ,'S'})
	aAdd(aSX7,{'TFE_CRLV'  	,'001' ,'TA0->TA0_DTVENC' 			  					,'TFE_DTCRLV' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TFE_CRLV' 				,'' ,'S'})
	aAdd(aSX7,{'TFE_CIPP'  	,'001' ,'TA0->TA0_DTVENC' 			  					,'TFE_DTCIPP' ,'P' ,'S' ,'TA0' ,1 ,'xFilial("TA0")+M->TFE_CIPP' 				,'' ,'S'})
	                                                                          
	//-----------------
	//ºPREPARANDO SX9
	//-----------------	
	aADD(aSX9, {"SA1"	,"" ,"TB2" ,"A1_COD"				,"TB2_FORNEC"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0"	,"" ,"TB5" ,"		"				,"TB5_CODLAM"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SA2"	,"" ,"TEK" ,"A2_COD"				,"TEK_FORNEC"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SB1"	,"" ,"TEK" ,"B1_COD"				,"TEK_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGAPLA",""	,"TEL" ,"		"				,"TEL_PLACA"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0"	,"" ,"TEL" ,"		"				,"TEL_CRLV"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0"	,"" ,"TEL" ,"		"				,"TEL_CIPP"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SB1"	,"" ,"TF0" ,"		"				,"TF0_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGAMTR","" ,"TF0" ,"		"				,"TF0_ORIGEM"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGAMTR","" ,"TF0" ,"		"				,"TF0_PROCED"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGAMTR","" ,"TF0" ,"		"				,"TF0_CODTRA"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TB7MTR","" ,"TF0" ,"		"				,"TF0_CODTIP"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0"	,"" ,"TF0" ,"		"				,"TF0_LICGER"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"QAA"	,"" ,"TF0" ,"		"				,"TF0_RESPEX"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SA4"	,"" ,"TF0" ,"		"				,"TF0_CDTRAN"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"DA4"	,"" ,"TF0" ,"		"				,"TF0_CODMOT"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SA2"	,"" ,"TF0" ,"		"				,"TF0_FORREC"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SE4"	,"" ,"TF0" ,"		"				,"TF0_CONPAG"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SF4"	,"" ,"TF0" ,"		"				,"TF0_TES	"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"FOR"	,"" ,"TF0" ,"		"				,"TF0_FORNNF"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SM4"	,"" ,"TF0" ,"		"				,"TF0_MENPAD"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})	
	aADD(aSX9, {"TB7" 	,"" ,"TF0" ,"TB7_TIPO+TB7_CODTIP" 	,"TF0_TIPO+TF0_CODTIP"  ,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SAH" 	,"" ,"TF1" ,"AH_UNIMED" 			,"TF1_UNIDAD"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TEG" 	,"" ,"TF1" ,"TEG_CODIGO"			,"TF1_CODPOL"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TAX" 	,"" ,"TF1" ,"TAX_CODRES"			,"TF1_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0" 	,"" ,"TF1" ,"TA0_CODLEG"			,"TF1_IDMETO"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TAX" 	,"" ,"TF2" ,"TAX_CODRES"			,"TF2_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})	
	aADD(aSX9, {"TELTF0","" ,"TF4" ,"		"				,"TF4_PLACA"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGATAF","" ,"TF5" ,"		"				,"TF5_DEPTO"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TF7" 	,"" ,"TF5" ,"		"				,"TF5_CODPNT"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SB1" 	,"" ,"TF5" ,"		"				,"TF5_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SC2" 	,"" ,"TF5" ,"		"				,"TF5_ORDPRO"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"QAA" 	,"" ,"TF6" ,"		"				,"TF6_MAT"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TB6COL","" ,"TF8" ,"		"				,"TF8_ACONDI"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TF8COL","" ,"TF8" ,"		"				,"TF8_COLET"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SGATAF","" ,"TF9" ,"		"				,"TF9_DEPTO"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TF7" 	,"" ,"TF9" ,"		"				,"TF9_CODPNT"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SB1" 	,"" ,"TF9" ,"		"				,"TF9_CODRES"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"SC2" 	,"" ,"TF9" ,"		"				,"TF9_ORDPRO"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"QAA" 	,"" ,"TFB" ,"		"				,"TFB_MAT"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TFDTF0","" ,"TFD" ,"		"				,"TFD_PLACA"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0" 	,"" ,"TFD" ,"		"				,"TFD_CRVL"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0" 	,"" ,"TFD" ,"		"				,"TFD_CIPP"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TFETF0","" ,"TFE" ,"		"				,"TEE_PLACA"			,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0" 	,"" ,"TFE" ,"		"				,"TFE_CRLV"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	aADD(aSX9, {"TA0" 	,"" ,"TFE" ,"		"				,"TFE_CIPP"				,"U" ,"1" ,"N" ," " ,"S" ,"S"})
	
	
	//-----------------
	//ºPREPARANDO SXA
	//-----------------
	aAdd(aSXA,{"TF0" ,"1" ,STR0352,STR0352,STR0352,"U"})//"Residuos"
	aAdd(aSXA,{"TF0" ,"2" ,STR0353,STR0353,STR0353,"U"})//"Gerador"
	aAdd(aSXA,{"TF0" ,"3" ,STR0354,STR0354,STR0354,"U"})//"Transportador"
	aAdd(aSXA,{"TF0" ,"4" ,STR0146,STR0146,STR0146,"U"})//"Receptor"
	aAdd(aSXA,{"TF0" ,"5" ,STR0355,STR0355,STR0355,"U"})//"Nota Fiscal"

	//-----------------
	//ºPREPARANDO SXB
	//-----------------
	aAdd(aSXB,{ "TB5RES" ,"1" ,"01" ,"DB" 	,STR0919 ,STR0919 ,STR0919	,"TB5"})//"Receptores"
	aAdd(aSXB,{ "TB5RES" ,"2" ,"01" ,"01" 	,STR0146 ,STR0146 ,STR0146	,""})//"Receptor"
	aAdd(aSXB,{ "TB5RES" ,"4" ,"01" ,"01" 	,STR0146 ,STR0146 ,STR0146	,"TB5_FORNEC"})//"Receptor"
	aAdd(aSXB,{ "TB5RES" ,"4" ,"01" ,"02" 	,STR0920 ,STR0920 ,STR0920	,"TB5_LOJA"})//"Loja"
	aAdd(aSXB,{ "TB5RES" ,"4" ,"01" ,"03" 	,STR0187 ,STR0187 ,STR0187	,'NGSEEK("SA2",TB5->TB5_FORNEC+TB5->TB5_LOJA,1,"A2_NOME")'})//"Descricao"
	aAdd(aSXB,{ "TB5RES" ,"5" ,"01" ,""		,""		 ,""	  ,""		,"TB5->TB5_FORNEC"})
	aAdd(aSXB,{ "TB5RES" ,"5" ,"02" ,""		,""		 ,""	  ,""		,"TB5->TB5_LOJA"})
	aAdd(aSXB,{ "TB5RES" ,"6" ,"01" ,""		,""		 ,""	  ,""		,'TB5->TB5_STATUS = "1" .And. SGAFILTB5()'})		
	aADD(aSXB,{ "SGAMTR" ,"1" ,"01" ,"RE"	,STR0918 ,STR0918 ,STR0918 	,"SX5"})//"Manifesto de Residuos"
	aADD(aSXB,{ "SGAMTR" ,"2" ,"01" ,"01"	,""      ,""      ,""      	,"SGAA750SXB()"}) 
	aADD(aSXB,{ "SGAMTR" ,"5" ,"01" ,""  	,""      ,""      ,""      	,"&(ReadVar())"})
	aAdd(aSXB,{ "TELTF0" ,"1" ,"01" ,"DB"  	,STR0961 ,STR0961 ,STR0961 	,"TEL"})//"Caminhao"
	aAdd(aSXB,{ "TELTF0" ,"2" ,"01" ,"01"  	,STR0179 ,STR0179 ,STR0179 	,""})//"Placa"
	aAdd(aSXB,{ "TELTF0" ,"4" ,"01" ,"01"  	,STR0179 ,STR0179 ,STR0179 	,"TEL_PLACA"})//"Placa"
	aAdd(aSXB,{ "TELTF0" ,"4" ,"01" ,"02"  	,STR0961 ,STR0961 ,STR0961 	,"TEL_CODCAM"})//"Caminhao"
	aAdd(aSXB,{ "TELTF0" ,"4" ,"01" ,"03" 	,STR0194 ,STR0194 ,STR0194 	,'NGSEEK("DA3",TEL->TEL_CODCAM,1,"DA3->DA3_DESC")'})//"Nome"
	aAdd(aSXB,{ "TELTF0" ,"5" ,"01" ,""		,"" 	 ,""	  ,""	   	,"TEL->TEL_PLACA"})
	aAdd(aSXB,{ "TELTF0" ,"6" ,"01" ,""		,"" 	 ,""	  ,""	   	,'TEL->TEL_TRANSP == M->TF0_CDTRAN .And. TEL->TEL_STATUS = "1"'	})                                                                                                                 
	aAdd(aSXB,{ "TB7SGA" ,"1" ,"01" ,"DB" 	,STR0720 ,STR0720 ,STR0720 	,"TB7"})//"Tipo Destinacao"
	aAdd(aSXB,{ "TB7SGA" ,"2" ,"01" ,"01" 	,STR0721 ,STR0721 ,STR0721 	,""})//"Residuo + Tipo + Tip"
	aAdd(aSXB,{ "TB7SGA" ,"4" ,"01" ,"01" 	,STR0722 ,STR0722 ,STR0722 	,"TB7_CODTIP"})//"Cod. Tipo"
	aAdd(aSXB,{ "TB7SGA" ,"4" ,"01" ,"02" 	,STR0537 ,STR0537 ,STR0537 	,'NGSEEK("TB6",TB7->TB7_CODTIP+TB7->TB7_TIPO,1,"TB6_DESCRI")'})//"Descrição"
	aAdd(aSXB,{ "TB7SGA" ,"5" ,"01" ,""	  	,""	   	 ,""	  ,""	   	,"TB7->TB7_CODTIP"})
	aAdd(aSXB,{ "TB7SGA" ,"6" ,"01" ,""	  	,""	   	 ,""	  ,""	   	,'TB7->TB7_TIPO == M->TF0_TIPO'}) 
	aADD(aSXB,{ "TF7"	 ,"1" ,"01" ,"DB"	,STR0784 ,STR0784 ,STR0784 	,"TF7"})//"Pontos de Coleta"
	aADD(aSXB,{ "TF7"	 ,"2" ,"01" ,"01"	,STR0957 ,STR0957 ,STR0957 	,"   "})//"Departamento + Codigo"
	aADD(aSXB,{ "TF7"	 ,"3" ,"01" ,"01"	,STR0614 ,STR0614 ,STR0614 	,"#CMB60SXB()"})//"Cadastra Novo"
	aADD(aSXB,{ "TF7"	 ,"4" ,"01" ,"01"	,STR0955 ,STR0955 ,STR0955 	,"TF7_DEPTO"})//"Departamento"
	aADD(aSXB,{ "TF7"	 ,"4" ,"01" ,"02"	,STR0016 ,STR0016 ,STR0016 	,"TF7_CODIGO"})//"Código"
	aADD(aSXB,{ "TF7"	 ,"4" ,"01" ,"03"	,STR0537 ,STR0537 ,STR0537 	,"TF7_DESCRI"})//"Descricao"
	aADD(aSXB,{ "TF7"	 ,"5" ,"01" ,"  "	," "	 ," "	  ," "	 	,"TF7->TF7_CODIGO"})
	aADD(aSXB,{ "TF7"	 ,"6" ,"01" ,"  "	,""  	 ,""	  ,""		,"TF7->TF7_DEPTO == M->TF5_DEPTO"})
	aADD(aSXB,{ "TF8COL" ,"1" ,"01" ,"RE"	,STR0359 ,STR0359 ,STR0359 	,"SX5"})//"Coletores"
	aADD(aSXB,{ "TF8COL" ,"2" ,"01" ,"01"	," "	 ," "	  ," "	 	,"SG510COLTRB()"})
	aADD(aSXB,{ "TF8COL" ,"5" ,"01" ,"  "	," "	 ," "	  ," "	 	,"NGRETSXB('SB1->B1_COD')"})
	aADD(aSXB,{ "TB6COL" ,"1" ,"01" ,"RE"	,STR0358 ,STR0358 ,STR0358 	,"SX5"})//"Acondicionamentos"
	aADD(aSXB,{ "TB6COL" ,"2" ,"01" ,"01"	," "	 ," "	  ," "	 	,"SG510ACTRB()"})
	aADD(aSXB,{ "TB6COL" ,"5" ,"01" ,"  "	," "	 ," "	  ," "	 	,"NGRETSXB('TB6->TB6_CODTIP')"})
	aAdd(aSXB,{ "TFC" 	 ,"1" ,"01" ,"DB" 	,STR0787 ,STR0787 ,STR0787 	,"TFC"})//"Codigo do Ibama" 
	aAdd(aSXB,{ "TFC" 	 ,"2" ,"01" ,"01" 	,STR0786 ,STR0786 ,STR0786 	,""})//"Cod. Ibama"
	aAdd(aSXB,{ "TFC" 	 ,"3" ,"01" ,"01" 	,STR0614 ,STR0614 ,STR0614 	,""})
	aAdd(aSXB,{ "TFC" 	 ,"4" ,"01" ,"01" 	,STR0786 ,STR0786 ,STR0786 	,"TFC_IBAMA"})//"Cod. Ibama"
	aAdd(aSXB,{ "TFC" 	 ,"4" ,"01" ,"02" 	,STR0902 ,STR0902 ,STR0902 	,"TFC_DESCRI"})//"Nome IBAMA"
	aAdd(aSXB,{ "TFC" 	 ,"5" ,"01" ,""   	,""	   	 ,""		,"" 	,"TFC->TFC_CODIBA"})
	aAdd(aSXB,{ "SGAPLA" ,"1" ,"01" ,"DB" 	,STR0879 ,STR0879 ,STR0879 	,"DA3"})//"Caminhoes"
	aAdd(aSXB,{ "SGAPLA" ,"2" ,"01" ,"03" 	,STR0179 ,STR0179 ,STR0179 	,""})//"Placa"
	aAdd(aSXB,{ "SGAPLA" ,"2" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044 	,""})//"Veiculo"
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"01" ,"01" 	,STR0179 ,STR0179 ,STR0179 	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"01" ,"02" 	,STR0044 ,STR0044 ,STR0044 	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"01" ,"03" 	,STR0891 ,STR0891 ,STR0891 	,"DA3_DESC"})//"Modelo"
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044 	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"02" ,"02" 	,STR0891 ,STR0891 ,STR0891 	,"DA3_DESC"})//"Modelo"
	aAdd(aSXB,{ "SGAPLA" ,"4" ,"02" ,"03" 	,STR0179 ,STR0179 ,STR0179 	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "SGAPLA" ,"5" ,"01" ,""   	,""	  	 ,""	  ,""	 	,"DA3->DA3_PLACA"})
	aAdd(aSXB,{ "SGAPLA" ,"5" ,"02" ,""   	,""	  	 ,""	  ,""	  	,"DA3->DA3_COD"})
	aAdd(aSXB,{ "SGAPLA" ,"5" ,"03" ,""   	,""	  	 ,""	  ,"" 	    ,"DA3->DA3_DESC"}) 
	aAdd(aSXB,{ "TFDTF0" ,"1" ,"01" ,"DB" 	,STR0976 ,STR0976 ,STR0976 	,"DA3"})//"Caminhoes"
	aAdd(aSXB,{ "TFDTF0" ,"2" ,"01" ,"03" 	,STR0179 ,STR0179 ,STR0179	,""})
	aAdd(aSXB,{ "TFDTF0" ,"2" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044	,""})//"Veiculo"
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"01" ,"01" 	,STR0179 ,STR0179 ,STR0179	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"01" ,"02" 	,STR0044 ,STR0044 ,STR0044	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"01" ,"03" 	,STR0891 ,STR0891 ,STR0891	,"DA3_DESC"})
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"02" ,"02" 	,STR0891 ,STR0891 ,STR0891	,"DA3_DESC"})
	aAdd(aSXB,{ "TFDTF0" ,"4" ,"02" ,"03" 	,STR0179 ,STR0179 ,STR0179	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "TFDTF0" ,"5" ,"01" ,""		,""		 ,""	  ,""		,"DA3->DA3_PLACA"})
	aAdd(aSXB,{ "TFETF0" ,"1" ,"01" ,"DB" 	,STR0976 ,STR0976 ,STR0976 	,"DA3"})////"Caminhoes"
	aAdd(aSXB,{ "TFETF0" ,"2" ,"01" ,"03" 	,STR0179 ,STR0179 ,STR0179	,""})//"Placa"
	aAdd(aSXB,{ "TFETF0" ,"2" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044	,""})//"Veiculo"
	aAdd(aSXB,{ "TFETF0" ,"4" ,"01" ,"01" 	,STR0179 ,STR0179 ,STR0179	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "TFETF0" ,"4" ,"01" ,"02" 	,STR0044 ,STR0044 ,STR0044	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "TFETF0" ,"4" ,"01" ,"03" 	,STR0891 ,STR0891 ,STR0891	,"DA3_DESC"})
	aAdd(aSXB,{ "TFETF0" ,"4" ,"02" ,"01" 	,STR0044 ,STR0044 ,STR0044	,"DA3_COD"})//"Veiculo"
	aAdd(aSXB,{ "TFETF0" ,"4" ,"02" ,"02" 	,STR0891 ,STR0891 ,STR0891	,"DA3_DESC"})//"Modelo"
	aAdd(aSXB,{ "TFETF0" ,"4" ,"02" ,"03" 	,STR0179 ,STR0179 ,STR0179	,"DA3_PLACA"})//"Placa"	
	aAdd(aSXB,{ "TFETF0" ,"5" ,"01" ,""		,""		 ,""	  ,""		,"DA3->DA3_PLACA"})
	
	aAdd(aSXB,{	"TF0" ,"1" ,"01" ,"DB" 	,"Tipo Destinacao" 		,"Tipo Destinacao"		 ,"Tipo Destinacao"		 ,"TB7"})
	aAdd(aSXB,{	"TF0" ,"2" ,"01" ,"01" 	,"Residuo + Tipo + Tip"	,"Residuo + Tipo + Tip"	 ,"Residuo + Tipo + Tip" ,""})
	aAdd(aSXB,{	"TF0" ,"4" ,"01" ,"01" 	,"Cod. Tipo"			,"Cod. Tipo"			 ,"Cod. Tipo"			 ,"TB7_CODTIP"})
	aAdd(aSXB,{	"TF0" ,"4" ,"01" ,"02" 	,"Descrição"			,"Descrição"			 ,"Descrição"			 ,'NGSEEK("TB6",TB7->TB7_CODTIP+TB7->TB7_TIPO,1,"TB6_DESCRI")'})
	aAdd(aSXB,{	"TF0" ,"5" ,"01" ,""	,""						,""						 ,""					 ,"TB7->TB7_CODTIP"})
	aAdd(aSXB,{	"TF0" ,"6" ,"01" ,""	,""						,""						 ,""					 ,'TB7->TB7_CODRES == M->TF0_CODRES .and. TB7->TB7_TIPO == M->TF0_TIPO'})

	//-----------------
	// HELP
	//-----------------
	aAdd(aHelp,{"A4_STATUS"	,STR0189})	//"Status da Transportadora"
	aAdd(aHelp,{"A4_DATAVA"	,STR0053})	//"Data da Validade"

	aAdd(aHelp,{"DA4_STATUS",STR0925})	//"Status do Motorista"
	aAdd(aHelp,{"DA4_TRANSP",STR0882})	//"Código do Transportadora"
	
	aAdd(aHelp,{"TAR_DETAL"	,STR0735})	//"Detalhes"
	
	aAdd(aHelp,{"TAX_IDENTI",STR0737})	//"Identificação"
	
	aAdd(aHelp,{"TB2_TPRECE",STR0723})  //"Tipo de Destino Externo. 1=Fornecedor;2=Cliente"
	aAdd(aHelp,{"TB2_SEGUN1",STR0789})	//"Latitude Segundos"
	aAdd(aHelp,{"TB2_SEGUN2",STR0791})	//"Longitude Segundos"
	aAdd(aHelp,{"TB2_TPLATI",STR0793})	//"Tipo Latitude"
	aAdd(aHelp,{"TB2_TPLONG",STR0795})	//"Tipo Longitude"
	
	aAdd(aHelp,{"TB5_CODLAM",STR0049})	//"Código Licença Ambiental"
	aAdd(aHelp,{"TB5_DESLAM",STR0051})	//"Desc. Licença Ambiental"
	aAdd(aHelp,{"TB5_DATAVA",STR0053})	//"Data da Validade"
	aAdd(aHelp,{"TB5_STATUS",STR1112})	//"Status do Receptor"
	aAdd(aHelp,{"TB5_MOTIVO",STR0982})	//"Motivo da Inatividade"
	aAdd(aHelp,{"TB5_DOCFIL",STR0983})	//"Filial do Documento"
	aAdd(aHelp,{"TB5_DOCTO"	,STR0984})	//"Documento Relacionado"
	
	aAdd(aHelp,{"TEK_FILIAL",STR0059})	//"Filial do Sistema"
	aAdd(aHelp,{"TEK_CODIGO",STR0861})	//"Cód. Contrato"
	aAdd(aHelp,{"TEK_FORNEC",STR0862})	//"Fornecedor"
	aAdd(aHelp,{"TEK_DESFOR",STR0864})	//"Desc. do Fornecedor"
	aAdd(aHelp,{"TEK_ANO"	,STR0866})	//"Ano de Vigência"
	aAdd(aHelp,{"TEK_CODRES",STR0082})	//"Código do Resíduo"
	aAdd(aHelp,{"TEK_DESCRE",STR0868})	//"Desc. de Residuo"
	aAdd(aHelp,{"TEK_VLTONE",STR0870})	//"Valor Tonelada"
	
	aAdd(aHelp,{"TEO_FILIAL",STR0059})  //"Filial do Sistema"
	aAdd(aHelp,{"TEO_CODRES",STR0872})  //"Codigo do Residuo"
	aAdd(aHelp,{"TEO_DATHIS",STR0873})  //"Data do Historico"
	aAdd(aHelp,{"TEO_HORHIS",STR0874})  //"Hora do Historico"
	aAdd(aHelp,{"TEO_USUARI",STR0875})  //"Usuario do Historico"
	aAdd(aHelp,{"TEO_OPERAC",STR0877})  //"Operacao do Historico"
	
	aAdd(aHelp,{"TB2_TPRECE",STR0723})  //"Tipo de Destino Externo. 1=Fornecedor;2=Cliente"

	aAdd(aHelp,{'TEL_FILIAL',STR0059})  //"Filial do sistema"
	aAdd(aHelp,{'TEL_PLACA', STR0883})  //"Informa a Placa do caminhão."
	aAdd(aHelp,{'TEL_CODCAM',STR0884})  //"Código do caminhão."
	aAdd(aHelp,{'TEL_NOMCAM',STR0885})  //"Nome do caminhão."
	aAdd(aHelp,{'TEL_TRANSP',STR0882})  //"Código da transportadora."
	aAdd(aHelp,{'TEL_NOMTRA',STR0345})  //"Razão social da transportadora."
	aAdd(aHelp,{'TEL_CODLAM',STR0886})	//"Código da licença ambiental do Caminhão."
	aAdd(aHelp,{'TEL_DATAVA',STR0334})  //"Data da validade da licença."
	aAdd(aHelp,{'TEL_DESLAM',STR0887})	//"Descricao da licença ambiental do caminhão."
	aAdd(aHelp,{'TEL_CRLV'  ,STR0888})  //"Código do Certificado de Registro de Licenciamneto de Veículo."
	aAdd(aHelp,{'TEL_DTCRLV',STR0347})  //"Data da validade do CRLV."
	aAdd(aHelp,{'TEL_CIPP'  ,STR0350})  //"Código de Inspeção para Transporte de Produtos Perigosos."
	aAdd(aHelp,{'TEL_DTCIPP',STR0349})  //"Data da validade do CIPP."
	aAdd(aHelp,{'TEL_STATUS',STR0889})  //"Status do Caminhão. Indica se o mesmo está ativo ou inativo."
	aAdd(aHelp,{'TEL_MOTIVO',STR0890})  //"Descrição do motiva da inatividade do caminhão."
	aAdd(aHelp,{'TF0_FILIAL',STR0059})  //"Filial do Sistema"
	aAdd(aHelp,{'TF0_CODRES',STR0892})  //'Informe o código do resíduo do Manifesto de Resíduos. Pressione a tecla [F3] para selecionar um resíduo.'
	aAdd(aHelp,{'TF0_DESCRE',STR0893})  //'Descrição do resíduo do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_ORIGEM',STR0894})  //'Informe a origem do resíduo para o Manifesto de Resíduos. Pressione a tecla [F3] para selecionar uma origem.'
	aAdd(aHelp,{'TF0_DESORI',STR0895})  //'Descrição da origem do resíduo do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_PROCED',STR0896})  //'Informe a procedência para o Manifesto de Resíduos. Pressione a tecla [F3] para selecionar uma procedência.'
	aAdd(aHelp,{'TF0_DESPRO',STR0897})  //'Descrição da procedência do resíduo do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_CODTRA',STR0898})  //'Informe o tratamento/disposição do resíduo para o Manifesto de Resíduos. Pressione a tecla [F3] para selecionar um tratamento/disposição.'
	aAdd(aHelp,{'TF0_DESTRA',STR0899})  //'Descrição do tratamento do resíduo do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_NOMGER',STR0900})  //'Razão Social da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_ENDGER',STR0940})	//'Endereço da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_CIDGER',STR0941})	//'Município da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_ESTGER',STR0942})	//'Unidade federativa da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_TELGER',STR0943})	//'Telefone da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_LICGER',STR0944})	//'Numero da licença da empresa geradora do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_CDTRAN',STR0945})	//'Código do transportador do Manifesto de Resíduos. Pressione a tecla [F3] para selecionar um responsável.'
	aAdd(aHelp,{'TF0_NOMTRA',STR0946})	//'Empresa/razão social do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_ENDTRA',STR0947})	//'Endereço do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_CIDTRA',STR0948})	//'Município do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_ESTTRA',STR0949})	//'Unidade federativa do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_TELTRA',STR0950})	//'Telefone do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_LICTRA',STR0951})	//'Numero da licença do transportador do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_RESPTR',STR0952})	//'Nome do responsável pela empresa de transporte do Manifesto de Resíduos.'
	aAdd(aHelp,{'TF0_NOMMOT',STR0953})	//'Nome do motorista para transporte dos Resíduos.'
	aAdd(aHelp,{'TF0_CODREC',STR0939})	//'Código do receptor dos resíduos do Manifesto de Resíduo. Pressione a tecla [F3] para selecionar um receptor.'
	aAdd(aHelp,{'TF0_NOMREC',STR0938})	//'Empresa/razão social do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_ENDREC',STR0937})	//'Endereço do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_CIDREC',STR0936})	//'Cidade do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_ESTREC',STR0935})	//'Unidade federativa do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_TELREC',STR0934})	//'Telefone do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_LICREC',STR0933})  //'Número da licença do receptor dos resíduos do Manifesto de Resíduo.'
	aAdd(aHelp,{'TF0_RESPRE',STR0304})  //'Nome do responsável pelo recebimento dos resíduos.'
	aAdd(aHelp,{'TF0_CARGRR',STR0305})  //'Cargo do responsável pelo recebimento dos resíduos.'
	aAdd(aHelp,{"TF0_CODTIP",STR0725})  //"Código do Tipo Destinção do Resíduo do Manifesto."
	aAdd(aHelp,{"TF0_DESTIP",STR0726})  //"Descrição do Tipo de Destinção do Resíduo do Manifesto."
	aAdd(aHelp,{"TF0_DTCOMP",STR1014})
	aAdd(aHelp,{"TF0_HRCOMP",STR1015})
	aAdd(aHelp,{"TF0_PESOTO",STR1016})
	aAdd(aHelp,{"TF0_PESOBA",STR1017})
	aAdd(aHelp,{"TF0_UNIBAL",STR1018+CRLF+STR1019+CRLF+STR1020+CRLF+STR1021})
	aAdd(aHelp,{"TF0_PESOL" ,STR1022})
	aAdd(aHelp,{"TF0_TIPO"  ,STR1023+CRLF+STR1024+CRLF+STR1025+CRLF+STR1026+CRLF+STR1027+CRLF+STR1028+CRLF+STR1029})
	aAdd(aHelp,{"TF0_NUMMTR",STR1030})
	aAdd(aHelp,{"TF0_STATUS",STR1031+CRLF+STR1032+CRLF+STR1033+CRLF+STR1034})
	aAdd(aHelp,{"TF0_RESPEX",STR1035})
	aAdd(aHelp,{"TF0_DTEGER",STR1036})
	aAdd(aHelp,{"TF0_CODMOT",STR1037})	
	aAdd(aHelp,{"TF0_DTRTRA",STR1038})
	aAdd(aHelp,{"TF0_TPRECE",STR1044+CRLF+STR1045+CRLF+STR1046})
	aAdd(aHelp,{"TF0_FORREC",STR1047})
	aAdd(aHelp,{"TF0_DTEREC",STR1048})
	aAdd(aHelp,{"TF0_MENNOT",STR1049})
	aAdd(aHelp,{"TF0_CONPAG",STR1050})
	aAdd(aHelp,{"TF0_TES"   ,STR1051})
	aAdd(aHelp,{"TF0_PREVEN",STR1052})
	aAdd(aHelp,{"TF0_TPDEST",STR1053+CRLF+STR1045+CRLF+STR1046})
	aAdd(aHelp,{"TF0_FORNNF",STR1054})
	aAdd(aHelp,{"TF0_MENPAD",STR1055})
	aAdd(aHelp,{"TF0_ESPEC1",STR1056})
	aAdd(aHelp,{"TF0_VOLUM1",STR1057})
	aAdd(aHelp,{"TF0_PBRUTO",STR1058})
	aAdd(aHelp,{"TF0_CODCOM",STR1082})
	aAdd(aHelp,{"TF0_DESEST",STR1083})
	aAdd(aHelp,{"TF0_UNIDAD",STR1084})
	aAdd(aHelp,{"TF0_EMPGER",STR1085})
	aAdd(aHelp,{"TF0_FILGER",STR1086})
	aAdd(aHelp,{"TF0_LICGER",STR1087})
	aAdd(aHelp,{"TF0_LOJREC",STR1088})
	aAdd(aHelp,{"TF0_NUM"   ,STR1089})
	aAdd(aHelp,{"TF0_DTALTE",STR1090})
	aAdd(aHelp,{"TF0_HRALTE",STR1091})
	aAdd(aHelp,{"TF0_LOJANF",STR1092})
	aAdd(aHelp,{"TF0_NOMDES",STR1093})
	aAdd(aHelp,{"TF1_FILIAL",STR0901})  //"Código da Filial do Sistema."
	aAdd(aHelp,{"TF1_CODRES",STR0727})  //"Código do Resíduo gerador do Poluente."
	aAdd(aHelp,{"TF1_CODPOL",STR0644})  //"Código do Poluente."
	aAdd(aHelp,{"TF1_DESPOL",STR0645})  //"Descrição do Poluente."
	aAdd(aHelp,{"TF1_DATA"	,STR0728})  //"Data do Coeficiente do Poluente."
	aAdd(aHelp,{"TF1_COEFIC",STR0729})  //"Coeficiente a ser multiplicado pelo Resíduo Gerado, para calcular o total de Poluente Gerado."
	aAdd(aHelp,{"TF1_UNIDAD",STR0648})  //"Unidade do Poluente gerado."
	aAdd(aHelp,{"TF1_METODO",STR0649})  //"Método de Medição Utilizado."
	aAdd(aHelp,{"TF1_IDMETO",STR0650})  //"Identificação do Método."
	aAdd(aHelp,{"TF1_CONSIG",STR0651})  //"Informação sigilosa? 1=Sim;2=Não"
	aAdd(aHelp,{"TF1_JUSSIG",STR0652})  //"Justificativa do Sigilo."
	aAdd(aHelp,{"TF2_FILIAL",STR0901})  //"Código da Filial do Sistema."
	aAdd(aHelp,{"TF2_CODRES",STR0730})  //"Código do Resíduo Monitorado."
	aAdd(aHelp,{"TF2_ANO"	,STR0731})  //"Ano do Monitoramento do Resíduo."
	aAdd(aHelp,{"TF2_EFICIE",STR0732})  //"Eficiência do Sistema de Tratamento utilizado."
	aAdd(aHelp,{"TF2_TIPMON",STR0733})  //"Tipo de Monitoramento utilizado para o Resíduo."
	
	aAdd(aHelp,{"TF3_FILIAL",STR0059})
	aAdd(aHelp,{"TF3_CODCOM",STR1082})
	aAdd(aHelp,{"TF3_CODFMR",STR1094})
	
	aAdd(aHelp,{"TF4_FILIAL",STR0059})
	aAdd(aHelp,{"TF4_TIPVEI",STR1039+CRLF+STR1040+CRLF+STR1041+CRLF+STR1042})
	aAdd(aHelp,{"TF4_PLACA" ,STR1043})
	aAdd(aHelp,{"TF4_CODCOM",STR1082})
	aAdd(aHelp,{"TF4_NOMVEI",STR1095})
	
	aAdd(aHelp,{"TF5_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TF5_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF5_DATA"  ,STR0223})  //"Informe a data de geração da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF5_DEPTO" ,STR0903})  //"Informe o código do Departamento na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF5_DESDEP",STR0914})  //"Descrição do Departamento da Estrutura Organizacional."
	aAdd(aHelp,{"TF5_CODPNT",STR0225})  //"Informe o código do ponto de coleta. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF5_DESCRI",STR0226})  //"Descrição do ponto de coleta."
	aAdd(aHelp,{"TF5_CODRES",STR0227})  //"Informe o código do Resíduo gerado. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF5_DESCRE",STR0228})  //"Descrição do Resíduo gerado."
	aAdd(aHelp,{"TF5_RESPON",STR0229})  //"Login do usuário que fez a inclusão da Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF5_NOMRES",STR0230})  //"Nome do usuário que fez a inclusão da Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF5_ORDPRO",STR0912})  //"Informe o código da Ordem de Produção relacionada a geração do Resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF5_OBSERV",STR0231})  //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF5_STATUS",STR0915+STR0916})//"4=Nao Conforme;5=Cancelada;6=Reaberta;"
	aAdd(aHelp,{"TF5_LIBRES",STR0233})  //"Verifica se libera a Ficha de Movimentação de Resíduos mesmo com Não conformidades. 1=Sim;2=Não"
	aAdd(aHelp,{"TF5_DESCNC",STR0910})  //"Informe observações pertinentes a não conformdiade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF5_FNC"   ,STR0909})  //"Código da Ficha de Não Conformidade gerada pela Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF5_CODOCO",STR0236})  //"Código da Ocorrência de Resíduos gerada pela Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF6_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TF6_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF6_MAT"   ,STR0245})  //"Informe a matrícula do funcionário responsável pela Ficha de Movimentação de Resíduos. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF6_NOME"  ,STR0246})  //"Nome do funcionário responsável pela Ficha de Movimentação de Resíduos."
	
	aAdd(aHelp,{"TF7_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TF7_DEPTO" ,STR0903})  //"Informe o código do Departamento na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF7_CODIGO",STR0215})  //"Informe o código que caracteriza o ponto de coleta."
	aAdd(aHelp,{"TF7_DESCRI",STR0216})  //"Informe a descrição do ponto de coleta."
	aAdd(aHelp,{"TF7_BITMAP",STR0217})  //"Informe uma imagem do ponto de coleta."
	
	aAdd(aHelp,{"TF8_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TF8_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF8_SEQUEN",STR0237})  //"Código da Sequencia do Acondicionamento+Coletor na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF8_ACONDI",STR0238})  //"Informe o código do acondicionamento dado ao coletor. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF8_DESCAC",STR0239})  //"Descrição do acondicionamento."
	aAdd(aHelp,{"TF8_COLET" ,STR0240})  //"Informe o código do coletor utilizado para armazenar o resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF8_DESCCO",STR0241})  //"Descrição do coletor."
	aAdd(aHelp,{"TF8_UNICOL",STR0242})  //"Unidade de medida do coletor."
	aAdd(aHelp,{"TF8_PESO"  ,STR0243})  //"Informe o peso do resíduo armazenado no coletor."
	aAdd(aHelp,{"TF8_UNIRES",STR0244})  //"Unidade de medida do Resíduo."
	aAdd(aHelp,{"TF8_ORIGEM",STR0904})  //"Informe qual a origem do coletor. 1=Locado;2=Comprado;3=Reutilizado com Retorno;4=Reutilizado sem Retorno"
	
	aAdd(aHelp,{"TF9_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TF9_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_DTALT" ,STR0247})  //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_HRALT" ,STR0248})  //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_USUALT",STR0249})  //"Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_NOMUSU",STR0250})  //"Nome do Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_DATA"  ,STR0223})  //"Informe a data de geração da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_DEPTO" ,STR0903})  //"Informe o código do Departamento na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF9_DESDEP",STR0914})  //"Descrição do Departamento da Estrutura Organizacional."
	aAdd(aHelp,{"TF9_CODPNT",STR0225})  //"Informe o código do ponto de coleta. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF9_DESCRI",STR0226})  //"Descrição do ponto de coleta."
	aAdd(aHelp,{"TF9_CODRES",STR0227})  //"Informe o código do Resíduo gerado. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF9_DESCRE",STR0228})  //"Descrição do Resíduo gerado."
	aAdd(aHelp,{"TF9_RESPON",STR0913})  //"Login do usuário que fez a inclusão da Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF9_NOMRES",STR0911})  //"Nome do usuário que fez a inclusão da Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF9_ORDPRO",STR0912})  //"Informe o código da Ordem de Produção relacionada a geração do Resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TF9_OBSERV",STR0231})  //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_STATUS",STR0915+STR0916})//"4=Nao Conforme;5=Cancelada;6=Reaberta;"
	aAdd(aHelp,{"TF9_LIBRES",STR0233})  //"Verifica se libera a Ficha de Movimentação de Resíduos mesmo com Não conformidades. 1=Sim;2=Não"
	aAdd(aHelp,{"TF9_DESCNC",STR0910})  //"Informe observações pertinentes a não conformdiade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_USUALT",STR0249})  //"Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_NOMUSU",STR0250})  //"Nome do Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TF9_FNC"   ,STR0909})  //"Código da Ficha de Não Conformidade gerada pela Ficha de Movimentação de Resóduos."
	aAdd(aHelp,{"TF9_CODOCO",STR0236})  //"Código da Ocorrência de Resíduos gerada pela Ficha de Movimentação de Resíduos."
	
	aAdd(aHelp,{"TFB_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TFB_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_DTALT" ,STR0247})  //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_HRALT" ,STR0248})  //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_USUALT",STR0249})  //"Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_NOMUSU",STR0250})  //"Nome do Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_MAT"   ,STR0245})  //"Informe a matrícula do funcionário responsável pela Ficha de Movimentação de Resíduos. Tecla [F3] Disponível."
	aAdd(aHelp,{"TFB_NOME"  ,STR0246})  //"Nome do funcionário responsável pela Ficha de Movimentação de Resíduos."
	
	aAdd(aHelp,{"TFA_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TFA_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_DTALT" ,STR0247})  //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_HRALT" ,STR0248})  //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_USUALT",STR0249})  //"Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_NOMUSU",STR0250})  //"Nome do Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_SEQUEN",STR0908})  //"Código da Sequencia do Acondicionamento+Coletor na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFA_ACONDI",STR0238})  //"Informe o código do acondicionamento dado ao coletor. Tecla [F3] Disponível."
	aAdd(aHelp,{"TFA_DESCAC",STR0239})  //"Descrição do acondicionamento."
	aAdd(aHelp,{"TFA_COLET" ,STR0240})  //"Informe o código do coletor utilizado para armazenar o resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TFA_DESCCO",STR0241})  //"Descrição do coletor."
	aAdd(aHelp,{"TFA_UNICOL",STR0242})  //"Unidade de medida do coletor."
	aAdd(aHelp,{"TFA_PESO"  ,STR0243})  //"Informe o peso do resíduo armazenado no coletor."
	aAdd(aHelp,{"TFA_UNIRES",STR0244})  //"Unidade de medida do Resíduo."
	aAdd(aHelp,{"TFA_ORIGEM",STR0904})  //"Informe qual a origem do coletor. 1=Locado;2=Comprado;3=Reutilizado com Retorno;4=Reutilizado sem Retorno"
	
	aAdd(aHelp,{"TFB_FILIAL",STR0901})  //"Código da Filial do Sistema"
	aAdd(aHelp,{"TFB_CODFMR",STR0222})  //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_DTALT" ,STR0247})  //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_HRALT" ,STR0248})  //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TFB_MAT"   ,STR0245})  //"Informe a matrícula do funcionário responsável pela Ficha de Movimentação de Resíduos. Tecla [F3] Disponível."
	aAdd(aHelp,{"TFB_NOME"  ,STR0246})  //"Nome do funcionário responsável pela Ficha de Movimentação de Resíduos."
	
	aAdd(aHelp,{"TFC_FILIAL",STR0059})	//"Filial do Sistema"
	aAdd(aHelp,{"TFC_CODIBA",STR0905})  //"Informe o código do IBAMA."
	aAdd(aHelp,{"TFC_IBAMA" ,STR0906})  //"Código definido pelo IBAMA para as empresas classificadas como Potencialmente Poluidoras."
	aAdd(aHelp,{"TFC_DESCRI",STR0907})  //"Descrição do Código IBAMA selecionado anteriormente."
	
	aAdd(aHelp,{'TFD_FILIAL',STR0059})	//"Filial do sistema."
	aAdd(aHelp,{'TFD_PLACA' ,STR0977})	//"Placa do cavalo."
	aAdd(aHelp,{'TFD_CAVALO',STR0978})	//"Código do cavalo."
	aAdd(aHelp,{'TFD_NOMCAV',STR1105})	//"Informe a Descrição."
	aAdd(aHelp,{'TFD_TRANSP',STR0329})	//"Código da transportadora"
	aAdd(aHelp,{'TFD_NOMTRA',STR0345})	//"Razão social da transportadora"
	aAdd(aHelp,{'TFD_CODLAM',STR0331})	//"Código da licença ambiental da transportadora"	
	aAdd(aHelp,{'TFD_DATAVA',STR0332})	//"Descricao da licença ambiental da transportadora"	
	aAdd(aHelp,{'TFD_DESLAM',STR1105})	//"Informe a Descrição."
	aAdd(aHelp,{'TFD_CRLV'  ,STR0888})	//"Código do Certificado de Registro de Licenciamneto de Veículo."
	aAdd(aHelp,{'TFD_DTCRLV',STR0347})	//"Data da validade do CRLV."
	aAdd(aHelp,{'TFD_CIPP'  ,STR0350})	//"Código de Inspeção para Transporte de Produtos Perigosos."
	aAdd(aHelp,{'TFD_DTCIPP',STR0349})	//"Data da validade do CIPP."
	aAdd(aHelp,{'TFD_STATUS',STR1106})	//"Informe o Status."
	aAdd(aHelp,{'TFD_MOTIVO',STR1107})	//"Informe o motivo da Inatividade."
	
	aAdd(aHelp,{'TFE_FILIAL',STR0059})	//"Filial do sistema."
	aAdd(aHelp,{'TFE_PLACA' ,STR1108})	//"Informe a Placa do Caminhão."
	aAdd(aHelp,{'TFE_CARRET',STR1109})	//"Informe a Carreta."
	aAdd(aHelp,{'TFE_NOMCAR',STR1105})	//"Informe a Descrição."
	aAdd(aHelp,{'TFE_TRANSP',STR0329})	//"Código da transportadora."
	aAdd(aHelp,{'TFE_NOMTRA',STR0345})	//"Razão social da transportadora."
	aAdd(aHelp,{'TFE_CODLAM',STR0331})	//"Código da licença ambiental da transportadora."
	aAdd(aHelp,{'TFE_DATAVA',STR1110})	//"Informe a Data de Validade do Resíduo."
	aAdd(aHelp,{'TFE_DESLAM',STR0332})	//"Descrição da licença ambiental da transportadora."
	aAdd(aHelp,{'TFE_CRLV'  ,STR0888})	//"Código do Certificado de Registro de Licenciamneto de Veículo."
	aAdd(aHelp,{'TFE_DTCRLV',STR0347})	//"Data da validade do CRLV."
	aAdd(aHelp,{'TFE_CIPP'  ,STR0350})	//"Código de Inspeção para Transporte de Produtos Perigosos."
	aAdd(aHelp,{'TFE_DTCIPP',STR0349})	//"Data da validade do CIPP."
	aAdd(aHelp,{'TFE_STATUS',STR1111})	//"Informe o Status do Resíduo."
	aAdd(aHelp,{'TFE_MOTIVO',STR1107})	//"Informe o motivo da Inatividade."

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA31INI()
Funcao Corrige base de dados	

@author  Elynton Fellipe Bazzo
@since   03/05/2013
@version P11
@return
/*/
//---------------------------------------------------------------------
Static Function UPDSGA31FIM()

	//Corrige tabela TB2
	dbSelectArea("TB2")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		If Empty(TB2->TB2_TPRECE) .and. TB2->TB2_TIPO != "1"
			RecLock("TB2",.F.)
			TB2->TB2_TPRECE := "1"
			MsUnlock("TB2")
		Endif
		dbSelectArea("TB2")
		dbSkip()
	End

Return
