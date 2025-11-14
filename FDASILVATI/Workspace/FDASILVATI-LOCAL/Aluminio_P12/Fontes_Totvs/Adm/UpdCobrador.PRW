#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuRec    ³ Autor ³ Paulo Augusto         ³ Data ³30/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para a implementacao   ³±±
±±³          ³ da rotina de cobradores para o programa Fina087a           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±             
±±³ Uso      ³ Financeiro                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AtuRec()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efetuando Atualizacao do Dicionario para Implementacao da rotina de Cobradores no FINA087"

ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema em modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Deseja continuar com a atualizacao do Dicionario Ref. aos Cobradores neste momento ? ", "Atenção"),If(lHistorico,(Processa({|lEnd| UpdFina87(@lEnd)},"Processando Atualizações Cobradores para o Recibo. Aguarde, processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Proc      ³ Autor ³Paulo Augusto          ³ Data ³30/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento para atualizacao de arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFina87(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
While !Eof()
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10)

		// atualiza SX1 - perguntes de relatorios
		ProcRegua(5)
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando perguntas de relatorios...")		        
		cTexto += FinAtuSX1()
		
		// atualiza SX3 - dicionario de dados
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando dicionario de dados...")		        
		cTexto += FinAtuSX3()
				
		// atualiza SX5 - Tabelas
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Parametros...")		        
		cTexto +=FinAtuSX5()
		
		// atualiza SX6 - Parametros
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Parametros...")		        
		cTexto +=FinAtuSX6()
        
        // atualiza SXB - consultas padroes
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando consultas padroes...")		        
		cTexto +=FinAtuSXB()                    
		
		ProcRegua(Len(aArqUpd))
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
		Next nX		
	
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

DEFINE FONT oFont NAME "Courier New" SIZE 9,14   //6,15
DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,810 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 395,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinAtuSX3 ³ Autor ³Paulo Augusto          ³ Data ³30/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX3()

Local aSX3   := {}
Local cOrdem
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3",;
			"X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

aAdd(aSX3, {'SAQ','01','AQ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','','€€€€€€€€€€€€€€','','',1,'„€','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','02','AQ_COD','C',6,0,'Codigo','Codigo','Code','Codigo do Cobrador','Codigo del Cobrador','Collector Code','@!','Existchav("SAQ")','€€€€€€€€€€€€€€¸ ','','',1,'…€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','03','AQ_NOME','C',40,0,'Nome','Nombre','Name','Nome do Cobrador','Nombre del Cobrador','Collector`s name','@!','texto()','€€€€€€€€€€€€€€ ','','',1,'„€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','04','AQ_END','C',40,0,'Endereco','Direccion','Address','Endereco do Cobrador','Direccion del Cobrador','Collector address','@!','texto()','€€€€€€€€€€€€€€ ','','',1,'„€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','05','AQ_BAIRRO','C',20,0,'Bairro','Barrio','District','Bairro do Cobrador','Barrio del Cobrador','Collector District','@!','texto() .or. vazio()','€€€€€€€€€€€€€€ ','','',1,'„€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','06','AQ_MUN','C',15,0,'Municipio','Municipio','City','Municipio do Cobrador','Municipio del Cobrador','Collector City','@!','texto().or.vazio()','€€€€€€€€€€€€€€ ','','',1,'„€','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','07','AQ_EST','C',5,0,'Estado','Provincia','State','Sigla da Federacao','Sigla de la Provincia','State acronym','@!','ExistCpo("SX5","12"+M->AQ_EST)','€€€€€€€€€€€€€€ ','','12',1,'„€','','','','','','','','','','','','','','','010','','S','',''} )
aAdd(aSX3, {'SAQ','08','AQ_CEP','C',8,0,'CEP','CP','Zip Code','Cod  Enderecamento Postal','Codigo Postal','Zip Code','@R 99999-999','naovazio()','€€€€€€€€€€€€€€ ','','',1,'†À','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','09','AQ_TEL','C',15,0,'Telefone','Telefono','Phone','Numero do Telefone','Numero de Telefono','Phone Number','@!','','€€€€€€€€€€€€€€ ','','',1,'–À','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','10','AQ_FAX','C',15,0,'FAX','FAX','FAX','Numero do Fax do Cobrador','Num. del FAX del Cobrador','Col. Fax Number','@!','','€€€€€€€€€€€€€€ ','','',1,'–À','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','11','AQ_EMAIL','C',30,0,'E-Mail','E-Mail','E-Mail','E-Mail','E-Mail','E-Mail','','','€€€€€€€€€€€€€€ ','','',1,'–À','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','12','AQ_TIPOREC','C',1,0,'Tipo  Recibo','Tipo  Recibo','Rec. Type','Contr. que tipo de Recibo','Contr. que tipo de Recibo','Cont. receip type','@!','Pertence("13")','€€€€€€€€€€€€€€ ','','',1,'–À','','','','S','','','','','1=Oficial;3=Nenhum','1=Oficial;3=Ninguno','1=Official;3=None','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','13','AQ_CGC','C',14,0,'RFC','RFC','RFC','RFC do Cobrador','RFC del Cobrador','Collector RFC','@!','','€€€€€€€€€€€€€€ ','','',1,'†À','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','14','AQ_FORNECE','C',6,0,'Fornecedor','Proveedor','Supplier','Cod.Cobr. como Fornecedor','Cod.Cobr. como Proveedor','Col. code as Supplier','@!','Vazio() .or. ExistCpo("SA2",M->AQ_FORNECE)','€€€€€€€€€€€€€€ ','','FOR',1,'†€','','','','N','','','','','','','','','','','001','','S','',''} )
aAdd(aSX3, {'SAQ','15','AQ_LOJA','C',2,0,'Loja','Sucursal','Unit','Loja Cobr.como Fornecedor','Sucursal Cob. como Provee','Col. unit as Supplier','@!','ExistCpo("SA2",M->AQ_FORNECE+M->AQ_LOJA)','€€€€€€€€€€€€€€ ','','',1,'†€','','','','N','','','','','','','','','','','002','','S','',''} )
aAdd(aSX3, {'SAQ','16','AQ_GERASE2','C',1,0,'Cta.Pag.Com.','Cta.Pag.Com.','Acc.Pbl.Com.','Contas a Pagar p/Comissao','Ctas. por pagar p/Comisio','Accts Payable for Commis.','@!','Pertence("12")','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','N','','','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','17','AQ_REGIAO','C',3,0,'Regiao','Region','Area','Regiao do Cobrador','Region del Cobrador','Col. region','@!','','€€€€€€€€€€€€€€ ','','',1,'†À','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','18','AQ_COMIS','N',5,2,'Comissao','Comision','Commission','Comissao do Cobrador','Comision del Cobrador','Col. Commission','@E 99.99','Positivo()','€€€€€€€€€€€€€€ ','','',1,'€','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','19','AQ_DIA','N',2,0,'Dia Pgto Com','Dia Pago Com','Com.Pay. Day','Dia de Pagto da Comissao','Dia de Pago de Comision','Commission Payment Day','99','M->AQ_DIA>=1 .and. M->AQ_DIA<=31','€€€€€€€€€€€€€€ ','','',1,'†€','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAQ','20','AQ_DDD','C',1,0,'Dias da Cond','Dias Condic.','Cond. Days','Dias(Mes)','Dias(Mes)','Days-Month','@!','Vazio() .or. pertence ("F")','€€€€€€€€€€€€€€ ','','',1,'†€','','','','N','','','','','F=Fora Mes','F=Fuera Mes','F=Out of Month','','','','','','S','',''} )
aAdd(aSX3, {'SAR','01','AR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal de sistema','System Branch','@!','','€€€€€€€€€€€€€€€','','',1,'€€','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','02','AR_CODCOBR','C',6,0,'Cod.Cobrador','Cod.Cobrador','Coll. Code','Codigo do Cobrador','Codigo do Cobrador','Collector Code','@!','ExistCpo("SAQ")','€€€€€€€€€€€€€€   ','','SAQ',1,'‡€','','S','','S','A','R','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','03','AR_COBNOME','C',40,0,'Cobrador','Cobrador','Collector','Nome do Cobrador','Nombre del Cobrador','Collector Name','@!','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','V','V','','','','','','','','FIN425CoNo()','','','S','',''} )
aAdd(aSX3, {'SAR','04','AR_ITEM','C',4,0,'Item','Item','Item','Item','Item','Item','','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','V','R','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','05','AR_SEQUENC','C',10,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','@!','NaoVazio()','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','A','R','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','06','AR_CODCLI','C',6,0,'Cod.Cliente','Cod.Cliente','Cust. Code','Codigo do Cliente','Codigo de Cliente','Customer Code','@!','NaoVazio() .and. ExistCpo("SA1")','€€€€€€€€€€€€€€ ','','SA1',1,'‡€','','S','','S','A','R','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','07','AR_LOJCLI','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Tienda del Cliente','Customer Unit','@!','NaoVazio()','€€€€€€€€€€€€€€ ','','',1,'1‡€','','S','','S','A','R','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SAR','08','AR_CLINOME','C',40,0,'Nome Cliente','Nomb Cliente','CustomerName','Nome Cliente','Nombre Cliente','Customer`s name','@!','','€€€€€€€€€€€€€€ ','If(!INCLUI,Posicione("SA1",1,xFilial("SA1")+SAR->AR_CODCLI+SAR->AR_LOJCLI,"A1_NOME")," ")','',1,'‡€','','','','S','V','V','','','','','','','','FIN425ClNo()','','','S','',''} )
aAdd(aSX3, {'SEX','01','EX_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','','€€€€€€€€€€€€€€€','','',1,'„€','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','02','EX_COBRAD','C',6,0,'Cod.Cobrador','Cobrador','Coll.Code','Codigo do Cobrador','Codigo del Cobrador','Collector Code','@!','ExistCpo("SAQ")','€€€€€€€€€€€€€€° ','','SAQ',1,'…€','','S','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','03','EX_NUM','C',6,0,'No. Recibo','Nro. Recibo','Receipt No.','Numero de Recibo','Numero de Recibo','Receipt Number','@!','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','04','EX_EMISSAO','D',8,0,'Dt Comissao','Fch Comision','Commiss.Dt.','Emissao de Comissao','Emision de la Comision','Issue of Commission','','','€€€€€€€€€€€€€€°','ddatabase','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','05','EX_CODCLI','C',6,0,'Cliente','Cliente','Customer','Codigo do Cliente','Codigo del Cliente','Custormer Code','@!','ExistCpo("SA1")','€€€€€€€€€€€€€€°','','SA1',1,'‡€','','','','S','','','','','','','','','','','001','','S','',''} )
aAdd(aSX3, {'SEX','06','EX_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Cliente','Tienda del Cliente','Custormer`s Unit','@!','ExistCpo("SA1",M->EX_CODCLI+M->EX_LOJA)','€€€€€€€€€€€€€€°','','',1,'‡€','','','','S','','','','','','','','','','','002','','S','',''} )
aAdd(aSX3, {'SEX','07','EX_TIPODOC','C',2,0,'Tipo Valor','Tipo Valor','Value Type','Tipo Valor','Tipo Valor','Value Type','@!','pertence(MVCHEQUE+"|EF|TF")','€€€€€€€€€€€€€€ ','','',1,'†€','','','','S','','','','','CH=CHEQUE;TF=DEPOSITO;EF=EM DINHEIRO','CH=CHEQUE;TF=DEPOSITO;EF=EFECTIVO','CH=CHECK;TF=DEPOSIT;EF=CASH','','','','','','S','',''} )
aAdd(aSX3, {'SEX','08','EX_TITULO','C',6,0,'Tit.Bx.Rec.','Tit.Canc.Rec','Bil.Pos.Rec.','Titulo Baixado no Recibo','Titulo Canc. en el Recibo','Bill Posted in Receipt','@!','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','09','EX_DATA','D',8,0,'Data Pagto','Fch Pago','Payment Date','Data do Pgto da Comissao','Fecha de Pago de Comision','Commission Payment Date','','','€€€€€€€€€€€€€€ ','','',1,'†€','','','','N','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','10','EX_MOEDA','N',2,0,'Moeda','Moneda','Currency','Moeda da Comissao','Moneda de la Comision','Commission currency','99','Fa012Moed()','€€€€€€€€€€€€€€ ','1','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','11','EX_BASE','N',17,2,'Valor Base','Valor Base','Base Value','Valor Base da Comissao','Valor Base de la Comision','Comission Base Value','@E 999,999,999,999.99','','€€€€€€€€€€€€€€ ','','',1,'Ÿ€','','','','S','','','','A012Calc()','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','12','EX_PORC','N',6,2,'% Valor Base','% Valor Base','% Base Value','% Comissao sobre Vl.Base','% Comision Sobre Vl. Base','% Commission / Base Value','@E 999.99','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','N','','','','A012Calc()','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','13','EX_COMIS','N',14,2,'Comissao','Comision','Commission','Valor da Comissao','Valor de la Comision','Commission Value','@E 99,999,999,999.99','','€€€€€€€€€€€€€€ ','','',1,'Ÿ€','','','','N','','','','A012CALC()','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','14','EX_VENCTO','D',8,0,'Vencto Comis','Vencto Comis','Comm.Due.Dt.','Vencimento da Comissao','Vencimiento de Comision','Commission Due Date','','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEX','15','EX_AJUSTE','C',1,0,'Ajuste Comis','Ajusta Comis','Comm.Adjust.','Ajusta Comis.no Recalculo','Ajusta Comis.en Recalculo','Adjust comm.during recalc','@!','Pertence("12")','€€€€€€€€€€€€€€ ','"2"','',1,'†€','','','','N','','','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S','',''} )
aAdd(aSX3, {'SEX','16','EX_SERREC','C',3,0,'Serie Recibo','Serie Recibo','RecSerialNbr','Serie do Recibo','Serie del Recibo','Receipt Serial Number','@!','','€€€€€€€€€€€€€€ ','','RN',1,'†€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','01','EY_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','','€€€€€€€€€€€€€€€','','',1,'„€','','','','','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','02','EY_COBRAD','C',6,0,'Cobrador','Cobrador','Collector','Codigo do Cobrador','Codigo del Cobrador','Collector Code','@!','ExistCpo("SAQ") .and. A013TipCob()','€€€€€€€€€€€€€€° ','','SAQ',1,'…€','','S','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','03','EY_TALAO','C',6,0,'Talao','Talonario','Check Book','Numero do Talao','Numero de Talonario','Check Book','@!','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','04','EY_TIPOREC','C',1,0,'Tipo Recibo','Tipo Recibo','Rec. Type','Tipo do Recibo','Tipo del Recibo','Receipt type','@!','Pertence("1")','€€€€€€€€€€€€€€ ','"1"','',1,'‡€','','','','S','','','','','1=Oficial','1=Oficial','1=Official','','','','','','S','',''} )
aAdd(aSX3, {'SEY','05','EY_DATA','D',8,0,'Data Entrega','Fch. Entrega','Del.Date','Data de Entrega do Talao','Fch.Entrega del Talonario','Check Book Deliv.Date','','','€€€€€€€€€€€€€€ ','dDataBase','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','06','EY_RECINI','C',6,0,'Recibo Inic.','Recibo Inic.','Init.Receip.','Recibo Inicial','Recibo Inicial','Initial Receipt','@!','','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','07','EY_RECFIN','C',6,0,'Recibo Final','Recibo Final','Fin. Receipt','Numero do Recibo Final','Numero del Recibo Final','Final Receipt Number','','A013QTDREC()','€€€€€€€€€€€€€€ ','','',1,'‡€','','','','S','','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','08','EY_RECPEND','N',5,0,'Qtd.Pendente','Ctd.Pendient','Pend. Qtty.','Qtd de Recibos Pendentes','Ctd. de Recibos Pendiente','No. of Pending Receipts','@E 99999','','€€€€€€€€€€€€€€ ','','',1,'–€','','','','S','S','','','','','','','','','','','','S','',''} )
aAdd(aSX3, {'SEY','09','EY_STATUS','C',1,0,'Status','Estatus','Status','Status do Recibo','Estatus del Recibo','Receipt Status','','Pertence ("12")','€€€€€€€€€€€€€€ ','"1"','',1,'‡€','','','','S','','','','','1=Aberto;2=Encerrado','1=Abierto;2=Cerrado','1=Open;2=Concluded','','','','','','S','',''} )
aAdd(aSX3, {'SEY','10','EY_SERIE','C',3,0,'Serie Recibo','Serie Recibo','RecSerialNbr','Serie do Recibo','Serie del Recibo','Receipt Serial Number','@!','','€€€€€€€€€€€€€€ ','','RN',1,'†€','','','','S','','','','','','','','','','','','','S','',''} )

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		IncProc("Verificando arquivo SX3....")
		If !dbSeek(aSX3[i,3])	
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek(aSX3[i,1]+"ZZ",.T.)
			If SX3->X3_ARQUIVO+SX3->X3_ORDEM == aSX3[i,1]+"ZZ"
				cOrdem := "ZZ"
			Else
				dbSkip(-1)
				If SX3->X3_ARQUIVO == aSX3[i,1]
					cOrdem := Soma1(SX3->X3_ORDEM)
				Else
					cOrdem := "01"
				EndIf
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(2)
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			SX3->X3_ORDEM := cOrdem
			dbCommit()        
			MsUnLock()
			
			cTexto += "Criado  " + aSx3[i][1] + " - " + aSx3[i][3] + Space(20 - (Len(aSx3[i][1] + " - " + aSx3[i][3] )))  + " no arquivo  SX3 " +  Chr(13) + Chr(10)
		Else
			If  aSX3[i,3] == "EY_COBRAD"
				RecLock("SX3",.F.)
				Replace X3_F3 with  "SAQ"
				dbCommit()        
				MsUnLock()
				cTexto += "O campo SEY - EY_COBRAD teve o seu conteudo acertado "  + Chr(13) + Chr(10)
			Else
				cTexto += "O campo " + aSx3[i][1] + " - " + aSx3[i][3]  +Space(20 - (Len(aSx3[i][1] + " - " + aSx3[i][3] )))  + " já existe no arquivo SX3 e por isso nao foi criado" + Chr(13) + Chr(10)
			EndIf
		EndIf
	EndIf
Next i
If dbSeek("AQ_CGC") 	
	RecLock("SX3",.F.)
	Replace X3_TITULO 	with 'CNPJ/CPF'
    Replace X3_DESCRIC	with 'CNPJ/CPF do cobrador'
	Replace X3_PICTURE  with '@R 99.999.999/9999-99'
	Replace X3_VALID	WITH 'Vazio() .Or. (Cgc(M->AQ_CGC) .And. Existchav("SAQ",M->AQ_CGC,3,"AQ_CGC"))'
	MsUnlock()
	cTexto += "O campo SAQ - AQ_CGC    teve o seu conteudo acertado "  + Chr(13) + Chr(10)
EndIf	

cTexto := "Tabelas atualizadas : " + cAlias + Chr(13) + Chr(10) + cTexto

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinAtuSX1 ³ Autor ³Paulo Augusto          ³ Data ³30/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX1()

Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.                                                                                                                          
Local cTexto := ''                

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
			"X1_GSC"    ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01", "X1_DEF02"  ,"X1_DEFSPA2","X1_DEFENG2", "X1_DEF03"  ,;
			"X1_DEFSPA3","X1_DEFENG3", "X1_DEF04","X1_DEFSPA4","X1_DEFENG4",  "X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_F3"}

aAdd(aSX1,{"AFI016","01","Data Inicial ?","?De Fecha ?","Initial Date ?","MV_CH1","D",8,0,0,"G","mv_par01","","","","01/01/2005","","","","","","","","","","","","","" })
aAdd(aSX1,{"AFI016","02","Data Final ?","?Fecha Final ?","Final Date ?","MV_CH2","D",8,0,0,"G","mv_par02","","","","31/12/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"AFI016","03","Do Cobrador ?","?De Cobrador ?","From Collector ?","MV_CH3","C",6,0,0,"G","mv_par03","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"AFI016","04","Ate o Cobrador ?","?A Cobrador ?","To Collector ?","MV_CH4","C",6,0,0,"G","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIN014","01","Considera da Data ?","?De Fecha ?","Consider From Date ?","MV_CH1","D",8,0,0,"G","mv_data_de","","","","01/01/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","02","Ate a Data ?","?A Fecha ?","To Date ?","MV_CH2","D",8,0,0,"G","mv_data_ate","","","","31/12/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","03","Do Cobrador ?","?De Cobrador ?","From Collector ?","MV_CH3","C",6,0,0,"G","mv_cobr_de","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIN014","04","Ate o Cobrador ?","?A Cobrador ?","To Collector ?","MV_CH4","C",6,0,0,"G","mv_cobr_ate","","","","ZZZZZZ","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIN014","05","Data de Pagamento ?","?Fecha de Pago ?","Payment Date ?","MV_CH5","D",8,0,0,"G","mv_data_pag","","","","31/12/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","06","Gera Ctas a Pagar ?","?Genera Cuentas a Pagar ?","Generate Accounts Payabl","MV_CH6","N",1,0,1,"C","mv_par06","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","07","Contabiliza On-Line ?","?Contabiliza en linea ?","Online Posting ?","MV_CH7","N",1,0,1,"C","mv_par07","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","08","Mostra Lct.Contabil ?","?Muestra Asientos ?","Display Accounting Entry","MV_CH8","N",1,0,1,"C","mv_par08","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","09","Do Vencimento ?","?De Vencimiento ?","From Due Date ?","MV_CH9","D",8,0,0,"G","mv_par09","","","","01/01/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","10","Ate Vencimento ?","?A Vencimiento ?","To Due Date ?","MV_CHA","D",8,0,0,"G","mv_par10","","","","31/12/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","11","Considera Data ?","?Considera Fecha ?","Consider Date ?","MV_CHB","N",1,0,1,"C","mv_par11","Vencimento","Vencimiento","Due Date","","Data Pagamento","Fecha de Pago","Payment Date","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","12","Gera Titulo por ?","?Genera Titulo por ?","Generate Bill per ?","MV_CHC","N",1,0,1,"C","mv_par12","Cobrador","Cobrador","Collector","","Recibo","Recibo","Receipt","Documento","Documento","Document","","","","","","",""})
aAdd(aSX1,{"FIN014","13","Prefixo Titulo ?","?Prefijo Titulo ?","Bill Prefix ?","MV_CHD","C",3,0,0,"G","mv_par13","","","","COB","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIN014","14","Qual a Moeda ?","?Que Moneda ?","Which Currency ?","MV_CHE","N",1,0,0,"C","mv_par14","1a Moeda","1a Moneda","Currency 1","","2a Moeda","2a Moneda","Currency 2","3a Moeda","3a Moneda","Currency 3","4a Moeda","4a Moneda","Currency 4","5a Moeda","5a Moneda","Currency 5",""})
aAdd(aSX1,{"FIR013","01","Do Cobrador ?","?De Cobrador ?","From Collector ?","MV_CH1","C",6,0,0,"G","mv_par01","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR013","02","Do Recibo ?","?De Recibo ?","From Receipt ?","MV_CH2","C",6,0,0,"G","mv_par02","","","","","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIR013","03","Da Serie ?","?Da Serie ?","From Serie ?","MV_CH3","C",3,0,0,"G","mv_par03","","","","","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIR014","01","Do Cobrador ?","?De Cobrador ?","From Collector ?","MV_CH1","C",6,0,0,"G","mv_par01","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR014","02","Ate Cobrador ?","?A Cobrador ?","To Collector ?","MV_CH2","C",6,0,0,"G","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR897","01","Considera da Data ?","?De Fecha ?","Consider From Date ?","MV_CH1","D",8,0,0,"G","mv_par01","","","","01/01/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIR897","02","Ate a Data ?","?A Fecha ?","To Date ?","MV_CH2","D",8,0,0,"G","mv_par02","","","","31/12/2005","","","","","","","","","","","","",""})
aAdd(aSX1,{"FIR897","03","Do Cobrador ?","?De Cobrador ?","From Collector ?","MV_CH3","C",6,0,0,"G","mv_par03","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR897","04","Ate o Cobrador ?","?A Cobrador ?","To Collector ?","MV_CH4","C",6,0,0,"G","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR897","05","Considera quais ?","?Cuales Considera ?","Consider wich ones ?","MV_CH5","N",1,0,1,"C","mv_par05","A Pagar","A Pagar","Payable","","Pagas","Pagadas","Paid","Ambas","Ambas","Both","","","","","","",""})
aAdd(aSX1,{"FIR897","06","Qual Moeda ?","?Que Moneda ?","Which Currency ?","MV_CH6","N",1,0,1,"C","mv_par06","Moeda 1","Moneda 1","Currency 1","","Moeda 2","Moneda 2","Currency 2","Moeda 3","Moneda 3","Currency 3","Moeda 4","Moneda 4","Currency 4","Moeda 5","Moneda 5","Currency 5",""})
aAdd(aSX1,{"FIR897","07","Comissoes Zeradas ?","?Comisiones en cero ?","Commissions Zeroed ?","MV_CH7","N",1,0,1,"C","mv_par07","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",""})  
aAdd(aSX1,{"FIR897","08","Aglutina por ?","?Agrupa por ?","Group by ?","MV_CH8","N",1,0,1,"C","mv_par08","Por Cobrador","Por Cobrador","Collector","","Nao Aglutina","No agrupa","Do Not Group","","","","","","","","","",""})
aAdd(aSX1,{"FIR325","01","Do Cobrador  ?","?De Cobrador ?","From Collector ?","MV_CH1","C",6,0,0,"G","mv_par01","","","","","","","","","","","","","","","","","SAQ"})
aAdd(aSX1,{"FIR325","02","Ate Cobrador ?","?A Cobrador  ?","To Collector ?","MV_CH2","C",6,0,0,"G","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","SAQ"})

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		IncProc("Verificando arquivo SX1....")
		If !dbSeek(PadR(aSX1[i,1],10)+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
	   
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			cTexto += "Criada  a Pergunta " + aSX1[i,1] + " Ordem: " +aSX1[i,2] + Chr(13) + Chr(10)
		Else 
			cTexto += "A  Pergunta " + aSX1[i,1] + " Ordem: " +aSX1[i,2] +  " já existe no arquivo SX1 e por isso nao foi criada." + Chr(13) + Chr(10)
		EndIf
	EndIf
Next i
 
cTexto := "Perguntas atualizadas: " +CHR(13)+CHR(10)  + cTexto

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinAtuSXB ³ Autor ³Paulo Augusto          ³ Data ³30/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SXB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FinAtuSXB()

Local aSXB   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
LOcal cAliasAnt :=  " "

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

aAdd(aSXb, {"SAQ   ","1","01","DB","Cobrador       ","Cobrador       ","Collector ","SAQ          " } )
aAdd(aSXb, {"SAQ   ","2","01","01","Codigo         ","Codigo         ","Code      ","SAQ->AQ_COD  " } )
aAdd(aSXb, {"SAQ   ","2","02","03","Nome           ","Nombre         ","Name      ","SAQ->AQ_NOME " } )
aAdd(aSXb, {"SAQ   ","3","01","01","Cadastra Novo  ","Registra Nuevo ","Add New   ","01           " } )
aAdd(aSXb, {"SAQ   ","4","01","01","Codigo         ","Codigo         ","Code      ","AQ_COD       " } )
aAdd(aSXb, {"SAQ   ","4","01","02","Nome           ","Nombre         ","Name      ","AQ_NOME      " } )
aAdd(aSXb, {"SAQ   ","4","02","01","Codigo         ","Codigo         ","Code      ","AQ_COD       " } )
aAdd(aSXb, {"SAQ   ","4","02","02","Nome           ","Nombre         ","Name      ","AQ_NOME      " } )
aAdd(aSXb, {"SAQ   ","5","01","01","               ","               ","          ","SAQ->AQ_COD  " } )

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		IncProc("Verificando arquivo SXB....")
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()   
			If cAliasAnt <> aSXB[i,1]
				cAliasAnt := aSXB[i,1]
				cTexto += "Criado  a consulta " + aSXB[i,1] + Chr(13) + Chr(10)
			EndIf	
		Else 
			If cAliasAnt <> aSXB[i,1]
				cAliasAnt := aSXB[i,1]
				cTexto += "A consulta "  + aSXB[i,1] + " já existe no arquivo SXB e por isso nao foi criada." + Chr(13) + Chr(10)
			EndIf	
		EndIf
	EndIf
Next i

cTexto := 'Consultas "F3"  atualizadas : ' + Chr(13) + Chr(10) + cTexto

Return cTexto                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX6 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX6()

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
              
aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

aAdd(asx6,{"  ", "MV_FORNCOB", "C", "Indica qual o codigo padrao para o Cobrador no ",  "Indica cual es el codigo estandar para el cobrador", "It indicates which is the standard code for the   ", "cadastro de fornecedores quando da implantacao de.","en el archivo de proveedores durante la implemen-", "Collector in the suppliers file when a bill ", "um titulo a pagar","tacion de un titulo a pagar","payable is implemented.","COBRAD00","COBRAD00","COBRAD00","S","S"})
aAdd(asx6,{"  ", "MV_UTILCOB","L", "Indica se utiliza cobrador na rotina FINA087A","Indica si se utiliza cobrador en la rutina FINA087", "Determine if it uses collector in FINA987A routine", "","", " ", "","",".T.",".T.",".T.","S","S"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek("  "+aSX6[i,2]) .And. !dbSeek(cFilAnt+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+":"+aSX6[i,4]+aSX6[i,7]+aSX6[i,10]+CHR(13)+CHR(10)
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			cTexto += "Incluído o parametro " + aSX6[i,2] + Chr(13) + Chr(10)			
			
			IncProc("Atualizando Parâmetros...") //
		Else
			cTexto += "O parâmetro " + aSX6[i,2] + Space(16 - (Len(aSX6[i,2]))) +  " já existe e não foi alterado." + Chr(13) + Chr(10)		
		EndIf
	EndIf
Next i


cTexto := "Incluídos novos parâmetros. Verifique as suas configurações e funcionalidades: " +;
	          Chr(13) + Chr(10) + cTexto + Chr(13) + Chr(10)
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINAtuSX5 ³ Autor ³pAULO aUGUSTO          ³ Data ³30/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao Cobradores no Financeiro ( FINA087A)           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX5()

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
Local cTexto :=""

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

aAdd(asx5,{"  ", "99","COB   ","000001","000001","000001"})
aAdd(asx5,{"  ", "00","99    ","Numeracao de Documentos Validos","Numeracion de Documentos Validos","Numbering of Valid Documents "})

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			lSX5	:= .T.
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		cTexto += "Incluída Tabela " +aSX5[i,2] + " - " + aSX5[i,3] + Chr(13) + Chr(10)			
			
			IncProc("Atualizando Parâmetros...") //
		Else
			cTexto += "A Tabela " +aSX5[i,2] + " - " + aSX5[i,3] +  Space(19 - (Len(aSX5[i,2] + " - " + aSX5[i,3]))) + " já existe e não foi alterado." + Chr(13) + Chr(10)		
		EndIf
		
	EndIf
Next i
cTexto := 'Tabelas Atualizadas : ' + Chr(13) + Chr(10) + cTexto
Return(cTexto)