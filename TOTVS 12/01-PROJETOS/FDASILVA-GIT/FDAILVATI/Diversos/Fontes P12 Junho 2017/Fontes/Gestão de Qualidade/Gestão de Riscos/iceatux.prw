#INCLUDE "FIVEWIN.CH"
#INCLUDE "ICEATUX.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ATUXICE        ³Autor³                      ³Data³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o Modulo SIGAICE			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ATUXICE ()									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATUXICE()
Local cSavNumEmp := cNumEmp
Local cSavEmpAnt := cEmpAnt
Local cSavFilAnt := cFilAnt
Local cPath      := " "
Local aAreaSX2   := " "              


aAreaSX2 := SX2->(GetArea())
SX2->(dbSetOrder(1))
SX2->(dbSeek("IC1"))
cPath := AllTrim(SX2->X2_PATH)
RestArea(aAreaSX2)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia dos campos principais a serem utiliza- ³
//³ dos.  														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAreaSX3 := SX3->(GetArea())
SX3->(dbSetOrder(2))
lRoda := (SX3->(dbSeek("ICD_OBJCON"))  .And. SX3->(dbSeek("IC9_TEMTAB")) .And. SX3->(dbSeek("IC6_CODFUN")))
RestArea(aAreaSX3)

If lRoda
	Return(NIL)
EndIf


If !ApMsgNoYes(STR0001+chr(13)+;	// "ANTES DA ATUALIZACAO DEVE SER FEITO UM BACKUP DOS DICIONARIOS"
             STR0002+CHR(13)+CHR(13)+;	// "E BASE DE DADOS."
			 STR0003+chr(13)+;	// "Implementacao de melhorias, no modulo de Gestao de Riscos"
             STR0004+chr(13)+;	// "para tanto, e necessaria a atualizacao das tabelas de"
             STR0005+chr(13)+;	// "dados envolvidas. Esse procedimento - compatibilizacao das tabelas - deve ser"
             STR0006+chr(13)+;	// "executado com acesso exclusivo, isto e, o sistema nao pode estar em uso por"
             STR0007+chr(13)+;	// "outro usuario. Se houver um grande volume de dados, o tempo de processamento"
             STR0008+chr(13)+;	// "para atualizacao podera ser demorado, portanto, e recomendavel que esta"
             STR0009+chr(13)+chr(13)+; //"atualizacao seja executada durante o periodo em que o sistema nao seja utilizado."
		     STR0015+chr(13)+;	// "FACA O BACKUP DA TABELA ICD*** SE ELA CONTER DADOS... "             
			 STR0010,STR0011)	// "Deseja iniciar a compatibilizacao das Tabelas ?" ### "Atencao"
	Final(STR0012)	// "Atualizacao do modulo Gestão de Riscos sera necessaria!"
Endif

dbCloseAll() //Fecha todos os arquivos na area corrente

//Abre o SIGAMAT.EMP em modo exclusivo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados compatibilizando a base de da ³
//³ para todas as empresas criadas.							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


dbCloseAll() //Fecha os arquivos abertos na area corrente                        

//Abre o SIGAMAT.EMP
OpenSm0()
dbGoTop()
While !SM0->(Eof())           
    
	//Salva a empresa+filial selecionada anteriormente
	cEmpAnt := SM0->M0_CODIGO
	cFilAnt := SM0->M0_CODFIL
       
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO,SM0->M0_CODFIL,,,,,{"SX5"})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compatibiliza os arquivos de dados para utilizacao do SigaICE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgRun(STR0013+SM0->M0_CODIGO,,{||CursorWait(),ICEAtuxSX5(),CursorArrow()}) //"Aguarde!!! Atualizando Tabelas utilizadas no modulo Gestao de Riscos na Empresa : " 
	
	SM0->(dbSeek(Soma1(SM0->M0_CODIGO),.T.))
	nRecno := SM0->(Recno())
	RpcClearEnv()

	//Fecha os arquivos da empresa atualizada	
	dbCloseAll()
	
	//Abre novamente o SIGAMAT.EMP e posiciona no proximo registro
	OpenSm0()
	SM0->(dbGoTo(nRecno))
	                     
	//Ajusta as Ordens do SX3
	///AjustaOrdSX() ajustar funcao
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a abertura da empresa acessada pelo usuario.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbCloseAll()                             
__CInternet  := NIL
LMSFINALAUTO := .F.

//Restaura as variaveis utilizadas na manipulacao da empresa+filial
cNumEmp := cSavNumEmp 
cEmpAnt := cSavEmpAnt 
cFilAnt := cSavFilAnt
   
Final(STR0014)       

Return(NIL)
                      


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuSX5	³ Autor ³Paulo Emidio de Barros ³ Data ³04/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Compatibiliza as Tabelas utilizadas no SIGAICE			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AtuSX5()													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEAtuxSX5()
Local aRegSX5 := {}
Local nReg    := 0

Aadd(aRegSX5,{"IA","ATF","ATIVO FIXO","ATIVO FIXO","COMPRAS"})
Aadd(aRegSX5,{"IA","COM","COMPRAS","COMPRAS","COMPRAS"})
Aadd(aRegSX5,{"IA","CTB","CONTABILIDADE GERENCIAL","CONTABILIDADE GERENCIAL","COMPRAS"})
Aadd(aRegSX5,{"IA","EST","ESTOQUE CUSTOS","ESTOQUE CUSTOS","COMPRAS"})
Aadd(aRegSX5,{"IA","FAT","FATURAMENTO","FATURAMENTO","COMPRAS"})
Aadd(aRegSX5,{"IA","FIN","FINANCEIRO","FINANCEIRO","COMPRAS"})
Aadd(aRegSX5,{"IA","GPE","GESTAO E ADMINISTRACO DE PESSOAL","GESTION Y ADMINSTRACION DE PERNONAL","COMPRAS"})
Aadd(aRegSX5,{"IA","ICE","CONTROLES INTERNOS","CONTROLES INTERNOS","INTERNAL CONTROLS"})
Aadd(aRegSX5,{"IA","PCP","PLANEJAMENTO DE CONTROLE DE PRODUCAO","PLANEJAMENTO DE CONTROLE DE PRODUCAO","COMPRAS"})
Aadd(aRegSX5,{"IA","QAD","CONTROLE DE AAUDITORIAS","CONTROLE NAO CONFORMIDADES","COMPRAS"})
Aadd(aRegSX5,{"IA","QNC","CONTROLE NAO CONFORMIDADES","CONTROLE NAO CONFORMIDADES","COMPRAS"})
Aadd(aRegSX5,{"IB","01","NOSSA MISSAO","NUESTRA MISSION","MISSION US"})
Aadd(aRegSX5,{"IB","02","POLITICA DE CONTROLES INTERNOS","POLITICA DE CONTROLES INTERNOS","INTERNAL CONTROL POLITIC"})
Aadd(aRegSX5,{"IB","03","ASPECTOS GERAIS DE CONTROLE","APSECTOS GENERALES DE CONTROL","GENERAL CONTROL ASPECT"})
Aadd(aRegSX5,{"IB","04","ADMINSTRACAO DE PESSOAL","ADMINISTRACION DE PERSONAL","PEOPLE ADMINISTRATION"})
Aadd(aRegSX5,{"IB","05","ADMINISTRACAO DE ATIVOS","ADMINISTRACION DE ACTIVOS","ATIVES ADMINISTRATION"})
Aadd(aRegSX5,{"IB","06","CAIXA E BANCOS","CAJA Y BANCOS","BANK AND CASH"})
Aadd(aRegSX5,{"IB","07","COMPRAS","COMPRAS","BUY"})
Aadd(aRegSX5,{"IB","08","COMPRAS DIRETAS","COMPRAS DIRECTAS","DIRECT BUY"})
Aadd(aRegSX5,{"IB","09","COMPRAS INDIRETAS E SERVICOS","COMPRAS INDIRECTAS E SERVICIOS","UNDIRECT BUY AND SERVICES"})
Aadd(aRegSX5,{"IB","10","IMPORTACOES","IMPORTACIONES","IMPORTATION"})
Aadd(aRegSX5,{"IB","11","CONTABILIDADE","CONTABILIDAD","ACCOUNT"})
Aadd(aRegSX5,{"IB","12","CONTROLE ORCAMENTARIO","CONTROL DE PRESUPUESTOS","ACCOUNT"})
Aadd(aRegSX5,{"IB","13","CREDITO E COBRANCA","CREDITO E COBRANCA","CREDIT AND"})
Aadd(aRegSX5,{"IB","14","CUSTOS","COSTOS","CUST"})
Aadd(aRegSX5,{"IB","15","DESPESAS DE VIAGENS","GASTOS DE VIAGENS","CUST OF TRIP"})
Aadd(aRegSX5,{"IB","16","CODIGO DE ETICA","CODIGO DE ETICA","ETIC CODE"})
Aadd(aRegSX5,{"IB","17","EXPEDICAO","EXPEDICION","EXPEDITION"})
Aadd(aRegSX5,{"IB","18","FATURAMENTO","FACTURACION","INVOICES"})
Aadd(aRegSX5,{"IB","19","FOLHA DE PAGAMENTO","HOJA DE PAGOS","PAYMENT SHEET"})
Aadd(aRegSX5,{"IB","20","FUNDO DE CAIXA","FONDOS DE CAJA","CASH FOUNDATION"})
Aadd(aRegSX5,{"IB","21","CONFLITOS DE INTERSSES","CONFLTOS","FIGHT AND ..."})
Aadd(aRegSX5,{"IB","22","INVENTARIOS E ESTOQUES","INVETARIOS Y STOCKS","INVENTARY AND STOCKS"})
Aadd(aRegSX5,{"IB","23","PAGAMENTOS","PAGOS","PAYMENTS"})
Aadd(aRegSX5,{"IB","24","MARKETING","MARKET","MARKETING"})
Aadd(aRegSX5,{"IB","25","PROCESSOS DE APROVACAO","PROCESOS DE APROBACION","APROVE PROCESS"})
Aadd(aRegSX5,{"IB","26","QUALIDADE TOTAL","CALIDAD TOTAL","TOTAL QUALITY"})
Aadd(aRegSX5,{"IB","27","RECEBIMENTOS DE CAIXA","COBROS DE CAJA","CASH RECIEVING"})
Aadd(aRegSX5,{"IB","28","RECEBIMENTOS DE MERCADORIAS","RECEBIMIENTOS DE MERCADORIAS","PRODUCT RECIEVING"})
Aadd(aRegSX5,{"IB","29","RECONCILIACAO BANCARIA","RECONCILIACION BANCARIA","BANK ASSERTATION"})
Aadd(aRegSX5,{"IB","30","SEGURANCA","SEGURIDAD","SECURITY"})
Aadd(aRegSX5,{"IB","31","SEGUROS","SEGUROS","SEGUROS"})
Aadd(aRegSX5,{"IB","32","SERVICOS ADMINISTRATIVOS","SERVICIOS ADMINISTRACTIVOS","ADMINISTRATIVE SERVICES"})
Aadd(aRegSX5,{"IB","33","SISTEMAS","SISTEMAS","SYSTEMS"})
Aadd(aRegSX5,{"IB","34","SUCATAS, MATERIAIS OBSOLETOS","SUCATAS, MATERIALES OBSOLETOS","RECICLE, OBSOLET ITEMS"})
Aadd(aRegSX5,{"IB","35","VENDAS","VENTAS","SALES"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as tabelas no SX5, que sao utilizadas na ICE        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
For nReg := 1 To Len(aRegSX5)
	If dbSeek(xFilial("SX5")+aRegSX5[nReg,1]+aRegSX5[nReg,2])
		RecLock("SX5",.F.)
	Else
		RecLock("SX5",.T.)
	EndIf               
	SX5->X5_FILIAL  := xFilial("SX5") 
	SX5->X5_TABELA  := aRegSX5[nReg,1]
	SX5->X5_CHAVE   := aRegSX5[nReg,2]
	SX5->X5_DESCRI  := aRegSX5[nReg,3]
	SX5->X5_DESCSPA := aRegSX5[nReg,4]
	SX5->X5_DESCENG := aRegSX5[nReg,5]
	MsUnLock()                  
Next nReg
                    
Return(NIL)
