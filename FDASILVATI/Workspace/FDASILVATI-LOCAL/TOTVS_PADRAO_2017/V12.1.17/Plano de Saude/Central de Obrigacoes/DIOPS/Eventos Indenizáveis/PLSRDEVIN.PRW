#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define _LF Chr(13)+Chr(10) // Quebra de linha.
#Define _BL 25
#Define __NTAM1  10
#Define __NTAM2  10
#Define __NTAM3  20
#Define __NTAM4  25
#Define __NTAM5  38
#Define __NTAM6  15
#Define __NTAM7  5
#Define __NTAM8  9
#Define __NTAM9  7
#Define __NTAM10 30
#Define __NTAM11 8
#Define Moeda "@E 999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.F., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt10L 		:= TFont():New("MS LineDraw Regular",10,10,,.F., , , , .t., .f.)
STATIC oFnt10T 		:= TFont():New("MS LineDraw Regular",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.F., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDEVIN

Relatório do Quadro Movimentação de Eventos Indenizáveis

@author Roger C
@since 22/01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDEVIN(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Movimentação de Eventos Indenizáveis"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Mov_Eventos_Indenizaveis_"+CriaTrab(NIL,.F.)
	PRIVATE nPagina		:= 0		// Já declarada PRIVATE na chamada de todos os quadros

	Pergunte(cPerg,.F.)

	oReport := FWMSPrinter():New(cFileName,IMP_PDF,.f.,nil,.t.,nil,@oReport,nil,nil,.f.,.f.,.t.)
	oReport:setDevice(IMP_PDF)
	oReport:setResolution(72)
	oReport:SetLandscape()
	oReport:SetPaperSize(9)
	oReport:setMargin(10,10,10,10)
	oReport:Setup()  //Tela de configurações

Else
	nPagina	:= 0	// Já declarada PRIVATE na chamada de todos os quadros, necessário resetar a cada quadro
		
EndIf

Processa( {|| aResult := PLSDEVIN() }, "DIOPS - Movimentação de Eventos Indenizáveis")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Movimentação de Eventos Indenizáveis')
	Return
EndIf 

cTitulo 	:= "Movimentação de Eventos Indenizáveis"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTEVIN(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	

Return

Static Function PRINTEVIN(aValores)

/*
aAdd(aInfoEve,{"33","Novos avisos referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"34","Novos avisos referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"35","Novos avisos referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"36","Novos avisos referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"37","Novos avisos referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"38","Novos avisos referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"39","Novos avisos referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"40","Novos avisos referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"41","Novos avisos referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"42","Novos avisos referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"43","Novos avisos referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"44","Novos avisos referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"45","Novos avisos referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"46","Novos avisos referentes a eventos ocorridos no mês n-13 e anteriores a essa data " } )

aAdd(aInfoEve,{"47","Baixa de evento por glosa referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"48","Baixa de evento por glosa referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"49","Baixa de evento por glosa referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"50","Baixa de evento por glosa referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"51","Baixa de evento por glosa referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"52","Baixa de evento por glosa referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"53","Baixa de evento por glosa referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"54","Baixa de evento por glosa referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"55","Baixa de evento por glosa referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"56","Baixa de evento por glosa referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"57","Baixa de evento por glosa referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"58","Baixa de evento por glosa referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"59","Baixa de evento por glosa referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"60","Baixa de evento por glosa referentes a eventos ocorridos no mês n-13 e anteriores a essa data " } )

aAdd(aInfoEve,{"65","Outras recuperações referentes a eventos ocorridos no mês " } )
aAdd(aInfoEve,{"66","Outras recuperações referentes a eventos ocorridos no mês n-1 " } )
aAdd(aInfoEve,{"67","Outras recuperações referentes a eventos ocorridos no mês n-2 " } )
aAdd(aInfoEve,{"68","Outras recuperações referentes a eventos ocorridos no mês n-3 " } )
aAdd(aInfoEve,{"69","Outras recuperações referentes a eventos ocorridos no mês n-4 " } )
aAdd(aInfoEve,{"70","Outras recuperações referentes a eventos ocorridos no mês n-5 " } )
aAdd(aInfoEve,{"71","Outras recuperações referentes a eventos ocorridos no mês n-6 " } )
aAdd(aInfoEve,{"72","Outras recuperações referentes a eventos ocorridos no mês n-7 " } )
aAdd(aInfoEve,{"73","Outras recuperações referentes a eventos ocorridos no mês n-8 " } )
aAdd(aInfoEve,{"74","Outras recuperações referentes a eventos ocorridos no mês n-9 " } )
aAdd(aInfoEve,{"75","Outras recuperações referentes a eventos ocorridos no mês n-10 " } )
aAdd(aInfoEve,{"76","Outras recuperações referentes a eventos ocorridos no mês n-11 " } )
aAdd(aInfoEve,{"77","Outras recuperações referentes a eventos ocorridos no mês n-12 " } )
aAdd(aInfoEve,{"78","Outras recuperações referentes a eventos ocorridos no mês n-13 e anteriores a essa data " } )

aAdd(aInfoEve,{"79","PEONA " } )
*/
// aValores[n,1] - Codigo do Evento 
// aValores[n,2] - Valores Mes 3 
// aValores[n,3] - Valores  
// aValores[n,4] - Valores  

Local lRet		:= .T.
Local nI		:= 1
Local nLinha	:= 105
Local aTotal	:= { { 0, 0, 0 }, { 0,0,0 }, { 0,0,0 } }		 
Local nTotLin	:= 0
Local cMsgCabec	:= "Movimentação de Eventos Indenizáveis"
Local cMsgTotal	:= ''
Local nPosTotal	:= 0
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro

Cabec1(@nLinha)

// Prepara Totalização Mensal por Grupo de Eventos para Impressão
For nI := 1 to Len(aValores)
	Do Case
		// 33 a 46 - Total dos novos avisos reconhecidos no mes 
		Case aValores[nI,1] >= '33' .and. aValores[nI,1] <= '46'  
			nPosTotal	:= 1
					
		// 47 a 60 - Total de baixa por glosa reconhecidas no mes 
		Case aValores[nI,1] >= '47' .and. aValores[nI,1] <= '60'  
			nPosTotal	:= 2
	
		// 65 a 78 - Total de outras recuperações reconhecidas no mes 
		Case aValores[nI,1] >= '65' .and. aValores[nI,1] <= '78'  
			nPosTotal	:= 3
			
		// Pular Peona
		Case aValores[nI,1] == '79'
			Loop

	EndCase

	aTotal[nPosTotal,1] += aValores[nI,2]
	aTotal[nPosTotal,2] += aValores[nI,3]
	aTotal[nPosTotal,3] += aValores[nI,4]

Next


For nI := 1 to Len( aValores )
	
	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab(cMsgCabec)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
		Cabec1(@nLinha)
	EndIf

	// Se for o primeiro item de cada grupo de eventos, imprime o totalizador
	If aValores[nI,1] == '33' .or. aValores[nI,1] == '47' .or. aValores[nI,1] == '65' 
		If aValores[nI,1] == '33' 
			cMsgTotal	:= 'Total dos novos avisos reconhecidos no mês (+) (Preestabelecido)'
			nPosTotal	:= 1
		ElseIf aValores[nI,1] == '47'
			cMsgTotal	:= 'Total de baixas por glosas reconhecidas no mês (-) (Preestabelecido)'
			nPosTotal	:= 2
		Else
			cMsgTotal	:= 'Total de outras recuperações reconhecidas no mês (Preestabelecido)'
			nPosTotal	:= 3
		EndIf
		
		nLinha += 1
		oReport:box(nLinha+5, 020, nLinha-10, 805) // Box
		oReport:Fillrect( {nLinha-10, 021, nLinha+5, 804 }, oBrush1)			
		oReport:Say(nLinha, 023, cMsgTotal, oFnt12N)						// Descrição  
		oReport:Say(nLinha, 473, PadL(Transform(aTotal[nPosTotal,1], Moeda),16), oFnt10T)		// Valor Mes 3
		oReport:Say(nLinha, 553, PadL(Transform(aTotal[nPosTotal,2], Moeda),16), oFnt10T)		// Valor Mes 2
		oReport:Say(nLinha, 633, PadL(Transform(aTotal[nPosTotal,3], Moeda),16), oFnt10T)		// Valor Mes 1
	
		nTotLin := aTotal[nPosTotal,1]+aTotal[nPosTotal,2]+aTotal[nPosTotal,3]
		oReport:Say(nLinha, 713, PadL(Transform(nTotLin, Moeda),16), oFnt10T)		// "TOTAL"
		nLinha += 15
	EndIf

	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab(cMsgCabec)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
		Cabec1(@nLinha)
	EndIf


	oReport:box(nLinha+5, 020, nLinha-10, 805) // Box

	// Se for PEONA faz acabamento assurado 
	If aValores[nI,1] == '79'
		oReport:Fillrect( {nLinha-10, 021, nLinha+5, 804 }, oBrush1)
	EndIf			

	oReport:Say(nLinha, 023, getInfoCdEve(aValores[nI,1]), oFnt12C)			// Descrição  
	oReport:Say(nLinha, 473, PadL(Transform(aValores[nI,2], Moeda),16), oFnt10L)		// Valor Mes 3
	oReport:Say(nLinha, 553, PadL(Transform(aValores[nI,3], Moeda),16), oFnt10L)		// Valor Mes 2
	oReport:Say(nLinha, 633, PadL(Transform(aValores[nI,4], Moeda),16), oFnt10L)		// Valor Mes 1

	nTotLin := aValores[nI,2]+aValores[nI,3]+aValores[nI,4]
	oReport:Say(nLinha, 713, PadL(Transform(nTotLin, Moeda),16), oFnt10L)		// "TOTAL"
	
	// Antes da PEONA dá um salto maior
	nLinha += IIf(aValores[nI,1] == '78', 30, 15 )	
		
Next

Return lRet

Static Function PLSDEVIN()
Local nCount	:= 0
Local aRetEVIN	:= 	{}
						
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B8L_CODIGO, B8L_VLMES1, B8L_VLMES2, B8L_VLMES3 "
cSql += " FROM " + RetSqlName("B8L")
cSql += " WHERE B8L_FILIAL = '" + xFilial("B8L") + "' " 
cSql += " AND B8L_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8L_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8L_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8L_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8L_CODIGO " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBEVI",.F.,.T.)
TcSetField("TRBEVI", "B8L_VLMES1",  "N", 16, 2 )
TcSetField("TRBEVI", "B8L_VLMES2",  "N", 16, 2 )
TcSetField("TRBEVI", "B8L_VLMES3",  "N", 16, 2 )

If !TRBEVI->(Eof())
	TRBEVI->(dbGoTop())
	Do While !TRBEVI->(Eof())
		nCount++
		aAdd( aRetEVIN, { TRBEVI->B8L_CODIGO, TRBEVI->B8L_VLMES3, TRBEVI->B8L_VLMES2, TRBEVI->B8L_VLMES1 } )
		TRBEVI->(DbSkip())		
	EndDo
EndIf
TRBEVI->(DbCloseArea())

Return( { nCount>0 , aRetEVIN } )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Cabec1

Função para facilitar a impressão de cabeçalho

@author Roger C
@since 30/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Cabec1(nLinha)
Local aMes := { 'Jan','Fev','Mar','Abr','Mai','Jun','Jul','Ago','Set','Out','Nov','Dez' }
Local nMes	:= Val(B3DRefere())			// Vai me retornar 1, 2, 3 ou 4 conforme o trimestre selecionado.
Default nLinha	:= 105

cMes3	:= aMes[nMes*3]		// 3, 6, 9, 12
cMes2	:= aMes[nMes*3-1]	// 2, 5, 8, 11 
cMes1	:= aMes[nMes*3-2]	// 1, 4, 7, 10	
	 
oReport:box(nLinha+5, 020, nLinha-10, 480) // Box
oReport:Say(nLinha, 023, "Descrição", oFnt12N)

oReport:box(nLinha+5, 480, nLinha-10, 560) // Box
oReport:Say(nLinha, 483, B3D->B3D_ANO+'/'+cMes3, oFnt12N)

oReport:box(nLinha+5, 560, nLinha-10, 640) // Box
oReport:Say(nLinha, 563, B3D->B3D_ANO+'/'+cMes2, oFnt12N)

oReport:box(nLinha+5, 640, nLinha-10, 720) // Box
oReport:Say(nLinha, 643, B3D->B3D_ANO+'/'+cMes1, oFnt12N)

oReport:box(nLinha+5, 720, nLinha-10, 805) // Box
oReport:Say(nLinha, 723, "Total Período", oFnt12N)

nLinha += 15

Return