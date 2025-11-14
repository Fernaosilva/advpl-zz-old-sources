#INCLUDE "gacr020.ch"
#INCLUDE "RWMAKE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GACR020  º Autor ³ Andre Veiga        º Data ³  03/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio da posicao do exemplar no acervo. Ajuste para    º±±
±±º          ³ relatorio personalizavel.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAC                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACR020
Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Eduardo de Souza      ³ Data ³31/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio da posicao do exemplar no acervo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GACR020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GACR020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local cPerg	:= "GAC020"
Local cAlias	:= GetNextAlias()

pergunte(cPerg,.F.)

oReport := TReport():New("GACR020",STR0003,cPerg,{|oReport| ReportPrint(oReport, @cAlias)},STR0001+STR0002) 

//Secao 1: Locais
oSection1 := TRSection():New(oReport,STR0008,{"JA3"})
TRCell():New(oSection1,"JA3_CODLOC","JA3",,,,.F.,) 
TRCell():New(oSection1,"JA3_DESLOC","JA3",,,,.F.,) 
//Secao 2: Publicacoes
oSection2 := TRSection():New(oSection1,STR0009,{"JM0"})
TRCell():New(oSection2,"JM0_PUBLIC"	,"JM0",,,,.F.,) 
TRCell():New(oSection2,"JM0_TITULO"	,"JM0",,,,.F.,)                                                                                                     
//Secao 3: Exemplares
oSection3 := TRSection():New(oSection2,STR0010,{"JM1"})
TRCell():New(oSection3,"JM1_EXEMPL"	,"JM1",,,,.F.,) 
TRCell():New(oSection3,"JM1_CHAMAD"	,"JM1",,,,.F.,) 
TRCell():New(oSection3,"JM1_TOMBO" ,"JM1",,,,.F.,) 
TRCell():New(oSection3,"TRB_STATUS" ,,If(Mv_PAR05=1,STR0013,STR0012),,20,.F.,{|| If((cAlias)->TRB_STATUS <> 0, STR0004, If((cAlias)->TRB_DESCAR <> 0, STR0005, "[ ]  [ ]" ))}) 
TRCell():New(oSection3,"INVENTARIO" ,,STR0011,,20,.F.,{|| STR0006})

oReport:SetPortrait()

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Eduardo de Souza       ³ Data ³31/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport, cAlias)
Local oSection1	:= oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)  
Local cFilUser := oSection1:GetSQLExp()
Local cWhere	:= Iif(!Empty(cFilUser),"%AND " + cFilUser + "%", "%%")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query para a selecao dos registros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oSection1:BeginQuery()

BeginSQL Alias cAlias

SELECT JA3.JA3_CODLOC, JA3.JA3_DESLOC, JM1.JM1_LOCACE, JM0.JM0_PUBLIC, JM0.JM0_TITULO, 
		JM1.JM1_PUBLIC, JM1.JM1_EXEMPL, JM1.JM1_CHAMAD, JM1.JM1_TOMBO,
		
		(select count (*) from 	%table:JMM% JMM
		WHERE
		JMM.%NotDEL% AND
		JMM.JMM_EXEMPL = JM1.JM1_EXEMPL AND
		JMM.JMM_DTENT = %Exp:Space(8)% ) AS TRB_STATUS, 
		
		(select count (*) from %table:JMP% JMP 
		WHERE JMP.%NotDel% And 
		JMP.JMP_EXEMPL = JM1.JM1_EXEMPL ) AS TRB_DESCAR
		
		from
		%table:JM0% JM0,
		%table:JM1% JM1,
		%table:JA3% JA3 		 
		where
		JM0.JM0_FILIAL = 	%xFilial:JM0% 	AND
		JM1.JM1_FILIAL = 	%xFilial:JM1%	AND
		JA3.JA3_FILIAL = 	%xFilial:JA3%	AND		
		JM0.JM0_PUBLIC >= 	%Exp:MV_PAR01%	AND
		JM0.JM0_PUBLIC <= 	%Exp:MV_PAR02% 	AND
		JM0.JM0_PUBLIC = JM1.JM1_PUBLIC 	AND
		JM1.JM1_LOCACE = JA3.JA3_CODLOC 	AND
		JM0.%NotDel% AND
		JM1.%NotDel% AND
		JA3.%NotDel%
		%Exp:cWhere%
		Order By JA3.JA3_CODLOC, JM0.JM0_PUBLIC , JM1.JM1_CHAMAD
EndSQL

oSection1:SetLeftMargin(5)

oSection2:SetParentQuery()
oSection2:SetParentFilter({|cParam| (cAlias)->JM1_LOCACE == cParam},{|| (cAlias)->JA3_CODLOC})
oSection2:SetLeftMargin(10)

oSection3:SetParentQuery()
oSection3:SetParentFilter({|cParam2| (cAlias)->JM1_PUBLIC == cParam2},{|| (cAlias)->JM0_PUBLIC})
oSection3:SetLeftMargin(15)
 
oSection1:EndQuery()

If MV_PAR05 == 2 //Inventario? 2=Nao
	oSection3:Cell("INVENTARIO"):Disable()
Endif

oSection1:Print()
Return