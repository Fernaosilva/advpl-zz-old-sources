// ษออออออออหออออออออป
// บ Versao บ 24     บ
// ศออออออออสออออออออผ
#INCLUDE "PROTHEUS.CH"
#INCLUDE "VEIVR050.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEIVR050  บ Autor ณ Ricardo Farinelli  บ Data ณ  31/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Veiculos Vendidos por Periodo.                บฑฑ
ฑฑบ          ณ Podera ou nao levar as devolucoes em consideracao.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VEIVR050()
Private lA1_IBGE := IIf(SA1->(FieldPos("A1_IBGE"))>0,.t.,.f.)
Private cGruVei  := PadR(AllTrim(GetMv("MV_GRUVEI")),TamSx3("B1_GRUPO")[1]," ")
VR050R3()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ OFPR140R3ณ Autor ณ  Thiago        ณ Data ณ 21/06/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Pecas sem Movimento de ENTRADA e SAIDA              |ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VR050R3()

Local aOrd           := {}
Local cDesc1         := STR0001  //Este programa tem como objetivo imprimir as vendas
Local cDesc2         := STR0002  //de veiculos realizadas no periodo selecionado.
Local cDesc3         := STR0003  //Poderao ser consideradas as devolucoes.
Local cPict          := ""
Local imprime        := .T.
Local wnrel          := "VEIVR050" // Coloque aqui o nome do arquivo usado para impressao em disco
Local cString        := "VV0"
Local aRet           := {}
Local aParambox      := {}
Private titulo       := STR0004  //Vendas de Veiculos no Periodo
Private nLin         := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private Cabec1       := STR0005 // [No.NF/Ser]   [Situacao][Dt Vda] [Tp Faturam.] [Tipo de Venda------------------][Tipo Operacao][Cliente----------------------]  [Cidade-------------------UF][Vendedor-------------] [Tran.Ent]"
Private Cabec2       := STR0006 // [C.In] [Marca------] [Fab/Mod] [Chassi do Veiculo------] [Codigo Modelo---------------] [Descricao Modelo------------] [Complemento Modelo] [Cor do Veiculo------------------------] [Tran.Sai]"
Private nTipo        := 15
Private aReturn      := { STR0007, 1, STR0008, 1, 2, 1, "", 1} //### //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01

dbSelectArea("VV0")
dbSetOrder(1)

wnrel := SetPrint(cString,wnrel,,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

AADD(aParamBox,{1,STR0087,(dDataBase-day(dDataBase)+1),"@D"    ,"Naovazio()"                          ,"",".T.",50,.T.}) // Data Inicial    ?
AADD(aParamBox,{1,STR0088,dDataBase                   ,"@D"    ,"Naovazio() .and. MV_PAR02>=MV_PAR01" ,"",".T.",50,.T.}) // Data Final      ?
AADD(aParamBox,{2,STR0089,"5",{'0='+STR0027,'1='+STR0028,'2='+STR0029,'3='+STR0030,'4='+STR0031,'5='+STR0049},100,"",.f.}) // Cons. Operacao    ?
AADD(aParamBox,{2,STR0090,"1",{'1='+STR0091,'2='+STR0092,'3='+STR0093},100,"",.f.}) // Tipo de Veiculo
AADD(aParamBox,{1,STR0094,space(6),"@!"    ,"" ,"SA3",".T.",50,.F.}) // Vendedor
AADD(aParamBox,{1,STR0096,dDataBase                   ,"@D"    ,"MV_PAR06<=dDataBase" ,"",".T.",50,.F.}) // Data Referencia
If ParamBox(aParamBox,STR0004,@aRet,,,,,,,,.t.,.t.)
	MV_PAR01 := aRet[1]
	MV_PAR02 := aRet[2]
	MV_PAR03 := aRet[3]
	MV_PAR04 := aRet[4]
	MV_PAR05 := aRet[5]
	MV_PAR06 := aRet[6]
	nTipo := IIf(aReturn[4]==1,15,18)
	RptStatus({|lEnd| VEIVR50IMP(@lEnd,wnrel,cString)},Titulo)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVEIVR50IMPบ Autor ณ Ricardo Farinelli  บ Data ณ  31/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar para a impressao do relatorio de vendas no บฑฑ
ฑฑบ          ณ periodo informado                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function VEIVR50IMP(lEnd,wnrel,cString) // Cabec1,Cabec2,Titulo,nLin)

Local nwnk    := 1
Local cCodCli := ""
Local cLojCli := ""
Local dDataVer:= Ctod("")
Local dDataDev:= Ctod("")
Local cSitNFI := ""


Private nValTot  := 0 // Valor Total da Transacao (valida)
Private nValPis  := 0 // Valor Total de Pis (valida)
Private nValCof  := 0 // Valor Total de Cofins (valida)
Private nValICM  := 0 // Valor Total de Icms (valida)
Private nValCom  := 0 // Valor Total de Comissao de Intermediarios (valida)
Private nValBru  := 0 // Valor Total de Lucro Bruto (valida)
Private nValTotC := 0 // Valor Total da Transacao (cancelada)
Private nValPisC := 0 // Valor Total de Pis (cancelada)
Private nValCofC := 0 // Valor Total de Cofins (cancelada)
Private nValICMC := 0 // Valor Total de Icms (cancelada)
Private nValComC := 0 // Valor Total de Comissao de Intermediarios (cancelada)
Private nValBruC := 0 // Valor Total de Lucro Bruto (cancelada)
Private aValores := {} // vetor com os totais por tipo de operacao
Private cTipo    := ""  
Private cAliasVV0:= "SQLVV0"

dbSelectArea(cString)
dbSetOrder(2)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(RecCount())

// Imprime primeiro as vendas, depois as devolucoes caso o parametro esteja configurado para considerar devolucoes

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_PAR01 = Data Inicial                                                     ณ
//ณMV_PAR02 = Data Final                                                       ณ
//ณMV_PAR03 = 0-venda,1-simulacao,2-transferencia,3-remessa,4-devolucao,5-todasณ
//ณMV_PAR04 = Considera Situacao da Nota Fiscal = Normal, Cancelada, Todas     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Titulo += 	STR0009+Dtoc(MV_PAR01)+STR0010+Dtoc(MV_PAR02)     //de # a
Titulo += 	IIF(MV_PAR03=="0",STR0011,; 						//Vendas
			IIF(MV_PAR03=="1",STR0012,;         				//Simulacao
			IIF(MV_PAR03=="2",STR0013,; 						//Transferencia,"
			IIf(MV_PAR03=="3",STR0014,; 						//Remessa,"
			IIf(MV_PAR03=="4",STR0015,STR0016)))))  			//Devolucao,Todas Operacoes
Titulo += 	STR0018 //"c/NF Cancelada)"###"c/NF Normal)"###"NF Canceladas e Normais)"

For nwnk := 1 to Iif(MV_PAR03=="5",5,1)
	
	cTipo := Alltrim(Str(IIf(MV_PAR03=="5",nwnk-1,Val(MV_PAR03)),0))
	
	cQuery := "SELECT VV0.R_E_C_N_O_ AS RECVV0 , VVA.R_E_C_N_O_ AS RECVVA "
	cQuery += "FROM "
	cQuery += RetSqlName( "VV0" ) + " VV0 " 
	cQuery += "INNER JOIN "+RetSQLName("VVA")+" VVA ON VVA.VVA_FILIAL = '"+xFilial("VVA")+"' AND VVA.VVA_NUMTRA = VV0.VV0_NUMTRA AND VVA.D_E_L_E_T_=' ' "
	cQuery += "WHERE " 
	cQuery += "VV0.VV0_FILIAL='"+ xFilial("VV0")+ "' AND VV0.VV0_OPEMOV = '"+cTipo+"' AND VV0.VV0_DATMOV >= '"+Dtos(MV_PAR01)+"' AND VV0.VV0_DATMOV <= '"+Dtos(MV_PAR02)+"' AND "
	If !Empty(mv_par05)
		cQuery += "VV0.VV0_CODVEN = '"+mv_par05+"' AND "
	Endif
	cQuery += "VV0.VV0_NUMNFI <> ' ' AND "
	If MV_PAR04<>"1"
		If MV_PAR04 == "2" 
			cQuery += "VV0.VV0_TIPFAT = '0' AND "  // NOVOS  
		Elseif MV_PAR04 == "3"
			cQuery += "VV0.VV0_TIPFAT = '1' AND "  // USADOS   
		Endif	
	Endif
	cQuery += "VV0.D_E_L_E_T_=' '"                                             
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasVV0, .T., .T. )

	Do While !( cAliasVV0 )->( Eof() )
		
		If lAbortPrint .or. lEnd
			@nLin,00 PSAY STR0020 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
  		VV0->( DbGoto( (cAliasVV0)->(RECVV0) ) )

		If nLin+3 > 58
			Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
			nLin := 9
		Endif
		
		// Posiciona nos principais arquivos
		VEIVR50POS()
		
		cSitNFI := VV0->VV0_SITNFI
		If VV0->VV0_SITNFI == "2"  // Verifica se NF estava devolvida na data informada no Parโmetro
			dDataDev := FM_SQL("SELECT D1_DTDIGIT FROM "+RetSQLName("SD1")+" WHERE D1_FILIAL='"+xFilial("SD1")+"' AND D1_NFORI='"+VV0->VV0_NUMNFI+"' AND D1_SERIORI='"+VV0->VV0_SERNFI+"' AND D_E_L_E_T_=' '")	
			If !Empty(MV_PAR06) 
				dDataVer := Dtos(MV_PAR06)
			Else
				dDataVer := Dtos(dDataBase)
			Endif
			If dDataDev <= dDataVer
				cSitNFI := "2"
			Else
				cSitNFI := "1"
			Endif		
		Endif		
		
		@ nLin,001 PSAY VV0->VV0_NUMNFI + "/" + FGX_MILSNF("VV0", 2, "VV0_SERNFI")
		@ nLin,015 PSAY IIf(cSitNfi=="1",STR0021,IIf(cSitNfi=="2",STR0022,STR0023)) //"Valida"# #"Devolvida"# #"Cancelada"
		@ nLin,025 PSAY VV0->VV0_DATMOV
		@ nLin,034 PSAY IIf(VV0->VV0_TIPFAT=="0",STR0024,IIf(VV0->VV0_TIPFAT=="1",STR0025,STR0026)) //"Veiculo Novo"# #"Veiculo Usado"# #"Fat.Direto"
		@ nlin,048 PSAY VV0->VV0_TIPVEN+"-"+Left(VV3->VV3_DESCRI,18)
		@ nLin,081 PSAY IIf(cTipo=="0",STR0027,;         			//Venda
						IIf(cTipo=="1",STR0028,; 			//Simulacao
						IIf(cTipo=="2",STR0029,; 			//Transferencia
						IIf(cTipo=="3",STR0030,STR0031)))) 	//Remessa # Devolucao
		@ nLin,096 PSAY VV0->VV0_CODCLI+"/"+VV0->VV0_LOJA+"-"+Substr(SA1->A1_NOME,1,21)
		If lA1_IBGE
			@ nLin,129 PSAY Left(VAM->VAM_DESCID,23)
			@ nLin,155 PSAY VAM->VAM_ESTADO
		Else
			@ nLin,129 PSAY Left(SA1->A1_MUN,23)
			@ nLin,155 PSAY SA1->A1_EST
		EndIf
		@ nLin,158 PSAY Left(VV0->VV0_CODVEN+"-"+IIf(Empty(SA3->A3_NREDUZ),Substr(SA3->A3_NOME,1,15),SA3->A3_NREDUZ),23)
		@ nLin,182 PSAY VVA->VVA_TRACPA
		nLin++
		@ nLin,001 PSAY VVA->VVA_CHAINT
		@ nLin,008 PSAY VV1->VV1_CODMAR+"-"+Subs(VE1->VE1_DESMAR,1,10)
		@ nLin,022 PSAY Transform(VV1->VV1_FABMOD,"@R ####/####")
		@ nLin,032 PSAY VV1->VV1_CHASSI
		@ nLin,058 PSAY VV1->VV1_MODVEI
		@ nLin,089 PSAY VV2->VV2_DESMOD
		@ nLin,120 PSAY VV1->VV1_COMMOD
		@ nLin,141 PSAY VV1->VV1_CORVEI+"-"+VVC->VVC_DESCRI
		@ nLin,182 PSAY VVA->VVA_NUMTRA
		nLin++
		// So existe registro no VVA se for venda ou devolucao
		If cTipo$"04"
			@ nLin,001 PSAY STR0032 //Valor da Venda:
			@ nLin,017 PSAY Transform(VVA->VVA_FATTOT,TM(VVA->VVA_FATTOT,12))
			@ nLin,030 PSAY STR0033 //Valor Pis:
			@ nLin,042 PSAY Transform(VVA->VVA_PISVEN,TM(VVA->VVA_PISVEN,12))
			@ nLin,055 PSAY STR0034 //Valor Cofins:
			@ nlin,068 PSAY Transform(VVA->VVA_COFVEN,TM(VVA->VVA_COFVEN,12))
			@ nLin,081 PSAY STR0035 //Valor ICMS:
			@ nLin,093 PSAY Transform(VVA->VVA_ICMVEN,TM(VVA->VVA_ICMVEN,12))
			@ nLin,106 PSAY STR0036 //Aliq. ICMS:
			@ nLin,118 PSAY Transform(VVA->VVA_ALIICM,TM(VVA->VVA_ALIICM,5))
			@ nLin,124 PSAY STR0037 //Comissao Intermediarios:
			@ nLin,149 PSAY Transform(0.00,TM(0.00,12))
			@ nLin,162 PSAY STR0038 //Lucro Bruto:
			@ nLin,175 PSAY Transform(VVA->VVA_LUCBRU,TM(VVA->VVA_LUCBRU,12))
			@ nLin,189 PSAY STR0074 //Valor Custo
			@ nLin,202 PSAY Transform(VVA->VVA_VCAVEI,TM(VVA->VVA_VCAVEI,12))
			nLin++
			@ nLin,001 PSAY STR0086 //Valor do IPI:
			DbSelectArea("SB1")
			DbSetOrder(7)
			DbSeek(xFilial("SB1")+cGruVei+VVA->VVA_CHAINT)
			cCodCli := VV0->VV0_CODCLI
			cLojCli := VV0->VV0_LOJA
			// LEASING -> Cliente Banco //
			If VV0->VV0_CATVEN == "7" .and. !Empty(VV0->VV0_CLIALI+VV0->VV0_LOJALI)
				cCodCli := VV0->VV0_CLIALI
				cLojCli := VV0->VV0_LOJALI
			EndIf
			DbSelectArea( "SD2" )
			DbSetOrder(3)
			If DbSeek( xFilial("SD2") + VV0->VV0_NUMNFI + VV0->VV0_SERNFI + cCodCli + cLojCli + SB1->B1_COD )
				@ nLin,017 PSAY Transform(SD2->D2_VALIPI,TM(SD2->D2_VALIPI,12))
			else
				@ nLin,017 PSAY Transform(0,TM(SD2->D2_VALIPI,12))
			endif
		Else
			@ nLin,001 PSAY STR0032 //Valor da Venda:
			@ nLin,017 PSAY Transform(VV0->VV0_VALMOV,TM(VV0->VV0_VALMOV,12))
			@ nLin,081 PSAY STR0035 //Valor ICMS:
			@ nLin,093 PSAY Transform(VV0->VV0_TOTICM,TM(VV0->VV0_TOTICM,12))
			@ nLin,106 PSAY STR0036 //Aliq. ICMS:
			@ nLin,118 PSAY Transform(VV0->VV0_ALIICM,TM(VV0->VV0_ALIICM,5))
		Endif
		nLin++
		
		// Totaliza Relatorio
		VEI50TOT()
		
		If nLin > 58
			Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
			nLin := 9
		Endif
		
		// Imprime Os Titulos Referentes a venda
		If cTipo == "0" .and. (!VV0->VV0_SITNFI$"02") // cancelamento ou devolucao
			@ nLin,020 PSAY STR0039 		//Cond. Pagamento:
			@ nLin,037 PSAY VV0->VV0_FORPAG+"-"+SE4->E4_DESCRI
			@ nLin,091 PSAY STR0040 		//Numero
			@ nLin,102 PSAY STR0041      	//Parcela
			@ nLin,110 PSAY STR0042 		//Vencimento
			@ nLin,121 PSAY STR0043 		//Valor
			@ nLin,130 PSAY STR0082+": ("+SA1->A1_DDD+")"+SA1->A1_TEL	//Tel
			@ nLin,150 PSAY STR0083+": "+substr(SA1->A1_END,1,35)+STR0084+SA1->A1_CEP		//End # CEP
			@ nLin,203 PSAY STR0085+" "	//DATA ENTR.
			@ Nlin,215 psay SD1->D1_DTDIGIT
			nLin++
			
			If nLin > 58
				Cabec(Titulo,Cabec1,Cabec2,wNrel,Tamanho,nTipo)
				nLin := 9
			Endif
			
			Do While !SE1->(Eof()) .and. SE1->E1_FILIAL==xFilial("SE1") .and. (SE1->E1_PREFIXO+Alltrim(SE1->E1_NUM)) == (SF2->F2_PREFIXO+VV0->VV0_NUMPED)
				If SE1->E1_PREFORI <> GetNewPar("MV_PREFVEI","VEI")
					dbSelectArea("SE1")				  
					DBSkip()
					loop
				endif
				@ nLin,091 PSAY SE1->E1_PREFORI+"/"+SE1->E1_NUM
				@ nLin,107 PSAY SE1->E1_PARCELA
				@ nLin,110 PSAY SE1->E1_VENCTO
				@ nLin,121 PSAY Transform(SE1->E1_VALOR,TM(SE1->E1_VALOR,12))
				nLin++
				
				If nLin > 58
					Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
					nLin := 9
				Endif
				
				SE1->(Dbskip())
			Enddo
			
			If nLin > 58
				Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
				nLin := 9
			Endif
			@ nLin,001 PSAY Replicate("-",220)
			nLin++
			If nLin+3 > 58
				Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
				nLin := 9
			Endif
			
		Else // outro tipo de transacao que nao seja a venda nao imprime os titulos
			@ nLin,001 PSAY Replicate("-",220)
			nLin++
			If nLin+3 > 58
				Cabec(Titulo,Cabec1,Cabec2,wnrel,Tamanho,nTipo)
				nLin := 9
			Endif
		Endif
		IncRegua()   
		dbSelectArea(cAliasVV0)
		( cAliasVV0 )->(Dbskip())
		
	Enddo 
	( cAliasVV0 )->( dbCloseArea() )

Next

// Imprime Totais
If nLin+3 > 58
	Cabec(Titulo,"","",wnrel,Tamanho,nTipo)
	nLin := 9
	VEI50IMTOT()
Else
	If nLin > 9
		Cabec(Titulo,"","",wnrel,Tamanho,nTipo)
		nLin := 9
	Endif
	VEI50IMTOT()
Endif
nlin := 80

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEIVR50POSบAutor  ณRicardo Farinelli   บ Data ณ  11/22/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPosiciona nos arquivos a serem utilizados pela rotina de    บฑฑ
ฑฑบ          ณimpressao                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VEIVR50POS()
// Saida de Veiculos - Avaliacao
VVA->( DbGoto( (cAliasVV0)->(RECVVA) ) )
// Cadastro de Veiculos
VV1->(DbsetOrder(1))
VV1->(Dbseek(xFilial("VV1")+VVA->VVA_CHAINT))
// Cadastro de Vendedores
VVF->(DbSetOrder(1))
VVF->(DbSeek(xFilial("VVF")+VV1->VV1_TRACPA))

SD1->(DbSetOrder(1))
SD1->(DbSeek(xFilial("SD1")+VVF->VVF_NUMNFI))
SA3->(DbsetOrder(1))
SA3->(Dbseek(xFilial("SA3")+VV0->VV0_CODVEN))
// Titulos e Receber (caso seja venda normal)
If cTipo=="0"
	SF2->(DBSetOrder(1))
	SF2->(DBSeek(xFilial("SF2")+VV0->VV0_NUMNFI+VV0->VV0_SERNFI))
	SE1->(DbsetOrder(1))
	SE1->(Dbseek(xFilial("SE1")+SF2->F2_PREFIXO+VV0->VV0_NUMPED))
Endif
// Cadastro de Cores
VVC->(DbsetOrder(1))
VVC->(Dbseek(xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI))
// Tipo de Venda
VV3->(Dbsetorder(1))
VV3->(Dbseek(xFilial("VV3")+VV0->VV0_TIPVEN))
// Marca
VE1->(DbsetOrder(1))
VE1->(Dbseek(xFilial("VV1")+VV1->VV1_CODMAR))
// Modelo
VV2->(DbsetOrder(1))
VV2->(Dbseek(xFilial("VV2")+VV1->(VV1_CODMAR+VV1_MODVEI)))
// Condicao de Pagamento
SE4->(DbsetOrder(1))
SE4->(Dbseek(xFilial("SE4")+VV0->VV0_FORPAG))
// Cadastro de Clientes
SA1->(DbsetOrder(1))
SA1->(Dbseek(xFilial("SA1")+VV0->VV0_CODCLI+VV0->VV0_LOJA))
// Cadastro de Cidades
If lA1_IBGE
	VAM->(DbsetOrder(1))
	VAM->(Dbseek(xFilial("VAM")+SA1->A1_IBGE))
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEI50TOT  บAutor  ณRicardo Farinelli   บ Data ณ  05/30/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTotaliza as variaveis de rodape tanto de venda normal quantoบฑฑ
ฑฑบ          ณde devolucao                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VEI50TOT()

Local nPos := 0

If cTipo$"04"
	If VV0->VV0_SITNFI=="0" // Nf Cancelada
		nValTotC += VVA->VVA_FATTOT
		nValPisC += VVA->VVA_PISVEN
		nValCofC += VVA->VVA_COFVEN
		nValICMC += VVA->VVA_ICMVEN
		nValComC += 0
		nValBruC += VVA->VVA_LUCBRU
	Elseif VV0->VV0_SITNFI=="1" // Nf Valida
		nValTot  += VVA->VVA_FATTOT
		nValPis  += VVA->VVA_PISVEN
		nValCof  += VVA->VVA_COFVEN
		nValICM  += VVA->VVA_ICMVEN
		nValCom  += 0
		nValBru  += VVA->VVA_LUCBRU
	Endif
Else
	If VV0->VV0_SITNFI=="0" // Nf Cancelada
		nValTotC += VV0->VV0_VALMOV
		nValICMC += VV0->VV0_TOTICM
	Elseif VV0->VV0_SITNFI=="1" // Nf Valida
		nValTot  += VV0->VV0_VALMOV
		nValICM  += VV0->VV0_TOTICM
	Endif
Endif

If cTipo$"04"
	If (nPos := Ascan(aValores,({|x| x[1]==cTipo+VV0->VV0_SITNFI}))) > 0
		aValores[nPos,2] += VVA->VVA_FATTOT
		aValores[nPos,3] += VVA->VVA_PISVEN
		aValores[nPos,4] += VVA->VVA_COFVEN
		aValores[nPos,5] += VVA->VVA_ICMVEN
		aValores[nPos,6] += 0
		aValores[nPos,7] += VVA->VVA_LUCBRU
	Else
		AAdd(aValores,({cTipo+VV0->VV0_SITNFI,VVA->VVA_FATTOT ,VVA->VVA_PISVEN,VVA->VVA_COFVEN ,VVA->VVA_ICMVEN ,0,VVA->VVA_LUCBRU}))
	Endif
Else
	If (nPos := Ascan(aValores,({|x| x[1]==cTipo+VV0->VV0_SITNFI}))) > 0
		aValores[nPos,2] += VV0->VV0_VALMOV
		aValores[nPos,5] += VV0->VV0_TOTICM
		aValores[nPos,6] += 0
	Else
		AAdd(aValores,({cTipo+VV0->VV0_SITNFI,VV0->VV0_VALMOV ,0,0,VV0->VV0_TOTICM,0,0}))
	Endif
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEI50IMTOTบAutor  ณRicardo Farinelli   บ Data ณ  05/30/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao da linha dos totais de venda ou devolucao         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VEI50IMTOT()
Local nwnk := 0
@ nLin,001 PSAY Replicate("-",100)+STR0050+Replicate("-",100)  //"[-Resumo de Notas--]"
nLin++
@ nLin,017 PSAY STR0051 	//"[-Total da Venda--]"
@ nLin,047 PSAY STR0052 	//"[----Total Pis----]"
@ nLin,080 PSAY STR0053 	//"[--Total Cofins---]"
@ nLin,112 PSAY STR0054 	//"[---Total ICMS----]"
@ nLin,158 PSAY STR0055 	//"[Total Com. Inter.]"
@ nLin,190 PSAY STR0056 	//"[---Lucro Bruto---]"
nLin++
@ nLin,001 PSAY STR0058 // //"Normais........"
@ nLin,017 PSAY Transform(nValTot,TM(nValTot,18))
@ nLin,047 PSAY Transform(nValPis,TM(nValPis,18))
@ nlin,080 PSAY Transform(nValCof,TM(nValCof,18))
@ nLin,112 PSAY Transform(nValIcm,TM(nValIcm,18))
@ nLin,158 PSAY Transform(nValCom,TM(nValCom,18))
@ nLin,190 PSAY Transform(nValBru,TM(nValBru,18))
nLin++
@ nLin,001 PSAY Replicate("-",220)
nLin++
@ nLin,001 PSAY Replicate("-",100)+STR0059+Replicate("-",100)  //[-Resumo Operacoes-]
nLin++
@ nLin,017 PSAY STR0051 //[-Total da Venda--]
@ nLin,047 PSAY STR0052 //[----Total Pis----]
@ nLin,080 PSAY STR0053 //[--Total Cofins---]
@ nLin,112 PSAY STR0054 //[---Total ICMS----]
@ nLin,158 PSAY STR0055 //[Total Com. Inter.]
@ nLin,190 PSAY STR0056 //[---Lucro Bruto---]
nLin++
If !Empty(aValores)
	Asort(aValores,,,{|x,y| x[1]<[y]})
	For nwnk := 1 to Len(aValores)
		@ nLin,001 PSAY Iif(aValores[nwnk,1]=="01",STR0060,; //Vendas.........
		Iif(aValores[nwnk,1]=="11",STR0061,; //Simulacao......
		Iif(aValores[nwnk,1]=="21",STR0062,; //Transferencia..
		Iif(aValores[nwnk,1]=="31",STR0063,; //Remessa........
		Iif(aValores[nwnk,1]=="41",STR0064,; //Devolucao......
		Iif(aValores[nwnk,1]=="00",STR0065,; //Vendas(c)......
		Iif(aValores[nwnk,1]=="10",STR0066,; //Simulacao(c)...
		Iif(aValores[nwnk,1]=="20",STR0067,; //Transf.(c).....
		Iif(aValores[nwnk,1]=="30",STR0068,; //Remessa(c).....
		Iif(aValores[nwnk,1]=="40",STR0069,""))))))))))					 //Devolucao(c)...
		@ nLin,017 PSAY Transform(aValores[nwnk,2],TM(aValores[nwnk,2],18))
		@ nLin,047 PSAY Transform(aValores[nwnk,3],TM(aValores[nwnk,3],18))
		@ nlin,080 PSAY Transform(aValores[nwnk,4],TM(aValores[nwnk,4],18))
		@ nLin,112 PSAY Transform(aValores[nwnk,5],TM(aValores[nwnk,5],18))
		@ nLin,158 PSAY Transform(aValores[nwnk,6],TM(aValores[nwnk,6],18))
		@ nLin,190 PSAY Transform(aValores[nwnk,7],TM(aValores[nwnk,7],18))
		nLin++
	Next
	@ nLin,001 PSAY Replicate("-",220)
	nLin++
Endif

Return