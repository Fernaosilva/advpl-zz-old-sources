#INCLUDE "BPMXFUN.ch"
#INCLUDE "protheus.ch"

#DEFINE X3_USADO_EMUSO    "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMCRIAIP6บAutor  ณMarcello            บFecha ณ 18/05/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere no arquivo IP6, quanto este e criado, os principais  บฑฑ
ฑฑบ          ณshapes utilizados pelo BPM.                                 บฑฑ
ฑฑบ          ณDeve ser colocada no campo X2_ROTINA no registro do IP6 no  บฑฑ
ฑฑบ          ณarquivo SX2.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMCriaIP6()
	Local aArea    := {}
	Local aCposIP6 := {}
	Local aPosCpos := {}
	Local aRegsIP6 := {}
	Local nLenCpos := 0
	Local nLenRegs := 0
	Local nG       := 0
	Local nH       := 0
	Local cFilIP6  := xFilial("IP6")
	Local cQuery   := ""
	Local cAliasIP := ""

	aArea := GetArea()	
	cQuery := "select count(*) NREGS from " + RetSqlName("IP6")
	cQuery += " where IP6_FILIAL = '" + cFilIP6 + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
	DbSelectArea(cAliasIP)
	(cAliasIP)->(DbGoTop())
	nH := (cAliasIP)->NREGS
	DbCloseArea()
	If nH == 0
		aArea    := GetArea()
		aCposIP6 := {"IP6_SHAPE","IP6_NOME","IP6_DESCR","IP6_IMAGEM","IP6_TIPO"}
		aRegsIP6 := {	{'001','Tarefa','Shape para representa็ใo de atividades'                                     ,'obj_atv_atividade.png',"0202000"},;
						{'002','Sub-Processo','Shape para representa็ใo de sub-processos'                            ,'obj_atv_subp_processo.png',"0201000"},;
						{'003','Tarefa (looping)','Shape para representa็ใo de atividades executadas n vezes'        ,'obj_atv_looping.PNG',"0203000"},;
						{'005','Tarefa (timeout)','Shape para representa็ใo de atividades com programa็ใo de timeout','obj_atv_atividade_timer.png',"0204000"},;
						{'008','Decisao (XOR)','Shape para representa็ใo de decisใo exclusiva (XOR)'                 ,'obj_gat_xor.png',"0301001"},;
						{'009','Decisao (AND)','Shape para representa็ใo de decisใo paralela (AND)'                  ,'obj_gat_and.png',"0303000"},;
						{'006','Timer','Shape para representa็ใo de evento temporizador'                             ,'obj_evto_intermediario_timer.png',"0102002"},;
						{'007','Mensagem','Shape para representa็ใo de evento de envio de mensagem'                  ,'obj_evto_intermediario_mensagem.png',"0102001"},;
						{'010','Inicio','Shape para representa็ใo do inํcio de um fluxo'                             ,'obj_evto_inicio.png',"0101000"},;
						{'011','Fim','Shape para a representa็ใo do final de um fluxo'                               ,'obj_evto_final.png',"0103000"},;
						{'012','Anotacao','Shape para comentแrios'                                                   ,'art_pad_anotacao.png',"0502000"},;
						{'013','Dado','Shape para documentos anexados'                                               ,'art_pad_dados.png',"0501000"},;
						{'014','Risco','Shape representando riscos'                                                  ,'art_esp_risco.png',"0500001"},;
						{'015','Melhoria','Shape representando pontos de melhoria no processo'                       ,'art_esp_melhoria.png',"0500002"},;
						{'016','Texto','Shape para inclusใo de textos no fluxo'                                      ,'landscape.png',"0500003"}}
		nLenCpos := Len(aCposIP6)
		nLenRegs := Len(aRegsIP6)
		For nG := 1 To nLenCpos
			Aadd(aPosCpos,IP6->(FieldPos(aCposIP6[nG])))
		Next
		DbSelectArea("IP6")
		For nG := 1 To nLenRegs
			IP6->(RecLock("IP6",.T.))
			Replace IP6->IP6_FILIAL With cFilIP6
			For nH := 1 To nLenCpos
				If aPosCpos[nH] <> 0
					IP6->(FieldPut(aPosCpos[nH],aRegsIP6[nG,nH]))
				Endif
			Next
			IP6->(MsUnLock())
		Next
		IP6->(DbCommit())
	Endif
	RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMCRIAIP7บAutor  ณMarcello            บFecha ณ 18/05/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere no arquivo IP7, quando este e criado, as propriedade บฑฑ
ฑฑบ          ณdos principais shapes utilizados pelo BPM.                  บฑฑ
ฑฑบ          ณDeve ser colocada no campo X2_ROTINA no registro do IP7 no  บฑฑ
ฑฑบ          ณarquivo SX2.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMCriaIP7()
	Local aArea    := {}
	Local aCposIP7 := {}
	Local aPosCpos := {}
	Local aRegsIP7 := {}
	Local nLenCpos := 0
	Local nLenRegs := 0
	Local nG       := 0
	Local nH       := 0
	Local cFilIP7  := xFilial("IP7")
	Local cQuery   := ""
	Local cAliasIP := ""
	Local nQTDADE_REGISTRO := 139
	
	aArea := GetArea()
	cQuery := "select count(*) NREGS from " + RetSqlName("IP7")
	cQuery += " where IP7_FILIAL = '" + xFilial("IP7") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
	DbSelectArea(cAliasIP)
	(cAliasIP)->(DbGoTop())
	nH := (cAliasIP)->NREGS
	DbCloseArea()
	
	If nH == 0
	
		aCposIP7 := {"IP7_SHAPE","IP7_ORDEM","IP7_ITEM","IP7_PROPR","IP7_TIPO","IP7_TAM","IP7_DEC","IP7_PICT","IP7_DONO","IP7_OBJETO","IP7_CBOX","IP7_EXEC","IP7_TITULO","IP7_TITESP","IP7_TITENG","IP7_F3"}
		aRegsIP7 := {	{'001','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'001','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'001','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'001','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'001','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'001','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'001','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'001','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'001','010','009','RESPONSAVEL','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','US2'},;
						{'001','011','010','NOMERESPONS','1',050,000,''                   ,'MICROSIGA ','2',' '                    ,'2','Nome do responsavel                                              ','Nome do responsavel                                              ','Nome do responsavel                                              ','   '},;
						{'001','014','013','ENVIARLINK ','3',001,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','   '},;
						{'001','015','014','REFERENCIA ','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','   '},;
						{'001','006','015','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'002','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'002','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'002','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'002','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'002','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'002','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'002','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'002','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'002','010','009','PROC       ','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','ID do processo representado pelo shape                           ','ID do processo representado pelo shape                           ','ID do processo representado pelo shape                           ','IP4'},;
						{'002','006','010','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'003','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'003','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'003','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'003','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'003','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'003','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'003','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'003','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'003','010','009','RESPONSAVEL','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','US2'},;
						{'003','011','010','NOMERESPONS','1',050,000,''                   ,'MICROSIGA ','2',' '                    ,'2','Nome do responsavel                                              ','Nome do responsavel                                              ','Nome do responsavel                                              ','   '},;
						{'003','015','013','CONDICAO   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina que testa a condicao para a execucao do looping           ','Rotina que testa a condicao para a execucao do looping           ','Rotina que testa a condicao para a execucao do looping           ','   '},;
						{'003','016','014','TEMPOAGENDA','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo para agendamento para proxima execucao                     ','Tempo para agendamento para proxima execucao                     ','Tempo para agendamento para proxima execucao                     ','   '},;
						{'003','017','015','REFERENCIA ','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','   '},;
						{'003','006','016','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'003','014','017','ENVIARLINK ','3',001,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','   '},;
						{'005','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'005','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'005','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'005','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'005','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'005','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'005','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'005','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'005','010','009','RESPONSAVEL','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','Codigo do responsavel pela execucao da tarefa                    ','US2'},;
						{'005','011','010','NOMERESPONS','1',050,000,''                   ,'MICROSIGA ','2',' '                    ,'2','Nome do responsavel                                              ','Nome do responsavel                                              ','Nome do responsavel                                              ','   '},;
						{'005','014','013','TPOESPERA  ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo para execucao da rotina de timeout (dd:hh:mm:ss)           ','Tempo para execucao da rotina de timeout (dd:hh:mm:ss)           ','Tempo para execucao da rotina de timeout (dd:hh:mm:ss)           ','   '},;
						{'005','015','014','TIMEOUT    ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina executada para timeout                                    ','Rotina executada para timeout                                    ','Rotina executada para timeout                                    ','   '},;
						{'005','016','015','TEMPOAGENDA','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo para agendamento para proxima execucao  (dd:hh:mm:ss)      ','Tempo para agendamento para proxima execucao (dd:hh:mm:ss)       ','Tempo para agendamento para proxima execucao (dd:hh:mm:ss)       ','   '},;
						{'005','017','016','REFERENCIA ','1',006,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','Atividade referencia para preenchimento do formulario            ','   '},;
						{'005','006','017','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'005','014','018','ENVIARLINK ','3',001,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','Enviar link da atividade via e-mail para o(s) participante(s)    ','   '},;
						{'006','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'006','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'006','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'006','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'006','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'006','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'006','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'006','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'006','010','009','TEMPOAGENDA','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Determina o quanto a execucao ficara suspesa (dd:hh:mm:ss)       ','Determina o quanto a execucao ficara suspesa (dd:hh:mm:ss)       ','Determina o quanto a execucao ficara suspesa (dd:hh:mm:ss)       ','   '},;
						{'006','011','010','CONDICAO   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina que testa a condicao para a execucao da pausa             ','Rotina que testa a condicao para a execucao da pausa             ','Rotina que testa a condicao para a execucao da pausa             ','   '},;
						{'006','006','011','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'007','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'007','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'007','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'007','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'007','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'007','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'007','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'007','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'007','010','009','DESTINAT   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Destinatarios da mensagem (separados por ";")                    ','Destinatarios da mensagem (separados por ";")                    ','Destinatarios da mensagem (separados por ";")                    ','   '},;
						{'007','012','011','TITULOMSG  ','1',100,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo (assunto) da mensagem                                     ','Titulo (assunto) da mensagem                                     ','Titulo (assunto) da mensagem                                     ','   '},;
						{'007','013','012','MENSAGEM   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto (corpo) da mensagem                                        ','Texto (corpo) da mensagem                                        ','Texto (corpo) da mensagem                                        ','   '},;
						{'007','014','013','ENVHTML    ','3',001,000,''                   ,'MICROSIGA ','1',' '                    ,'2','A mensagem sera enviada como arquivo HTML                        ','A mensagem sera enviada como arquivo HTML                        ','A mensagem sera enviada como arquivo HTML                        ','   '},;
						{'007','006','014','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'008','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'008','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'008','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'008','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'008','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'008','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'008','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'008','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'008','010','009','CONDICAO   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina que testa a condicao determinando se e verdadeira ou falsa','Rotina que testa a condicao determinando se e verdadeira ou falsa','Rotina que testa a condicao determinando se e verdadeira ou falsa','   '},;
						{'008','006','010','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'009','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'009','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'009','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'009','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'009','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'009','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'009','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'009','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'009','010','009','CONDICAO   ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina que testa a condicao determinando se e verdadeira ou falsa','Rotina que testa a condicao determinando se e verdadeira ou falsa','Rotina que testa a condicao determinando se e verdadeira ou falsa','   '},;
						{'009','011','010','TEMPOAGENDA','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo para agendamento para proxima execucao (dd:hh:mm:ss)       ','Tempo para agendamento para proxima execucao (dd:hh:mm:ss)       ','Tempo para agendamento para proxima execucao (dd:hh:mm:ss)       ','   '},;
						{'009','006','011','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'010','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'010','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'010','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'010','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'010','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'010','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'010','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'010','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'010','006','009','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','C usto fixo ou relativo ao tempo de execucao                     ','   '},;
						{'011','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'011','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'011','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'011','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','Comentarios sobre o Shape                                        ','   '},;
						{'011','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'011','007','006','META       ','1',011,000,'@R 99:99:99:99'     ,'MICROSIGA ','1',' '                    ,'2','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','Tempo medio esperado para execucao (dd:hh:mm:ss)                 ','   '},;
						{'011','008','007','AOENTRAR   ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','Rotina a ser executada quando a atividade for iniciada           ','   '},;
						{'011','009','008','AOSAIR     ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'1','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','Rotina a ser executada apos a atividade ser encerrada            ','   '},;
						{'011','006','009','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'012','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'012','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'012','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'012','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto com o comentario                                           ','Texto com o comentario                                           ','Texto com o comentario                                           ','   '},;
						{'013','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'013','002','002','TITULO     ','1',015,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Titulo do Shape                                                  ','Titulo do Shape                                                  ','Titulo do Shape                                                  ','   '},;
						{'013','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'013','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto com o comentario                                           ','Texto com o comentario                                           ','Texto com o comentario                                           ','   '},;
						{'014','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'014','002','002','NUMERO     ','1',003,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Numero (grau de risco)                                           ','Numero (grau de risco)                                           ','Numero (grau de risco)                                           ','   '},;
						{'014','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'014','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto com o comentario                                           ','Texto com o comentario                                           ','Texto com o comentario                                           ','   '},;
						{'014','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'014','006','006','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'015','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'015','002','002','NUMERO     ','1',003,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Numero (grau de importancia da melhoria)                         ','Numero (grau de importancia da melhoria)                         ','Numero (grau de importancia da melhoria)                         ','   '},;
						{'015','003','003','DESCRICAO  ','1',050,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Descricao do Shape                                               ','Descricao do Shape                                               ','Descricao do Shape                                               ','   '},;
						{'015','004','004','COMENTARIO ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto com o comentario                                           ','Texto com o comentario                                           ','Texto com o comentario                                           ','   '},;
						{'015','005','005','CUSTO      ','2',014,005,'@E 99,999,999.99999','MICROSIGA ','1',' '                    ,'2','Custo da atividade                                               ','Custo da atividade                                               ','Custo da atividade                                               ','   '},;
						{'015','006','006','TIPOCUSTO  ','1',001,000,''                   ,'MICROSIGA ','3','1=Fixo;2=Proporcional','2','Custo fixo ou proporcional ao tempo de execucao                  ','Custo fixo ou relativo ao tempo de execucao                      ','Custo fixo ou relativo ao tempo de execucao                      ','   '},;
						{'016','001','001','ID         ','2',004,000,''                   ,'MICROSIGA ','2',' '                    ,'2','ID Shape                                                         ','ID Shape                                                         ','ID Shape                                                         ','   '},;
						{'016','001','002','TEXTO      ','1',254,000,''                   ,'MICROSIGA ','1',' '                    ,'2','Texto com o comentario                                           ','Texto com o comentario                                           ','Texto com o comentario                                           ','   '}}
		nLenCpos := Len(aCposIP7)
		nLenRegs := Len(aRegsIP7)
		For nG := 1 To nLenCpos
			Aadd(aPosCpos,IP7->(FieldPos(aCposIP7[nG])))
		Next
		DbSelectArea("IP7")
		For nG := 1 To nLenRegs
			IP7->(RecLock("IP7",.T.))
			For nH := 1 To nLenCpos
				Replace IP7->IP7_FILIAL With cFilIP7
				If aPosCpos[nH] <> 0
					IP7->(FieldPut(aPosCpos[nH],aRegsIP7[nG,nH]))
				Endif
			Next
			IP7->(MsUnLock())
		Next
		IP7->(DbCommit())   
	 
	/*Verifica se a tabela IP7 estแ atualizada, caso contrแrio, remove os registros e cria novamente.*/
	ElseIf (nH > nQTDADE_REGISTRO)
		cQuery := "DELETE FROM " + RetSqlName("IP7")
	   
		If ( tcSQLExec(cQuery) >= 0 )
			BPMCriaIP7()
		EndIf			
	EndIf
	
	RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMCRIASX5บAutor  ณMarcello            บFecha ณ 29/06/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria as tabelas utilizadas pelo BPM                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMCriaSX5()
	Local cFilSX5  := xFilial("SX5")
	Local nLenTab  := 0
	Local nTab     := 0
	Local nCpo     := 0
	Local nItem    := 0
	Local aTabelas := {}

	nLenTab := 0
	
	//Tabela B0 (Be Zero) - acoes a serem controladas pelos objetos do BPM
	Aadd(aTabelas,{})
	nLenTab++
	Aadd(aTabelas[nLenTab],{"00","B0" ,"Acoes a serem controladas pelos objetos do BPM","Acciones que los objetos del BPM controlaran","Actions to be controlled by BPM objects"})
	Aadd(aTabelas[nLenTab],{"B0","001","U|Uso|Permissao usar a rotina"           ,"U|Uso|Autorizacion p/usar la rutina"         ,"U|Use|Permission to use the routine"})
	Aadd(aTabelas[nLenTab],{"B0","002","I|Incluir|Permissao para inclusao"       ,"I|Incluir|Autorizacion para inclusion"       ,"I|Add|Permission to add"})
	Aadd(aTabelas[nLenTab],{"B0","003","A|Alterar|Permissao para alteracao"      ,"A|Modificar|Autorizacion para modificacion"  ,"A|Edit|Permission to edit"})
	Aadd(aTabelas[nLenTab],{"B0","004","V|Visualizar|Permissao para visualizacao","V|Visualizar|Autorizacion para visualizacion","V|View|Permission to view"})
	Aadd(aTabelas[nLenTab],{"B0","005","E|Excluir|Permissao para exclusao"       ,"E|Borrar|Autorizacion para borrado"          ,"E|Delete|Permission to delete"})
	Aadd(aTabelas[nLenTab],{"B0","006","X|Executar|Permissao para execucao"      ,"X|Borrar|Autorizacion para ejecucion"        ,"X|Execute|Permission to execute"})
	Aadd(aTabelas[nLenTab],{"B0","007","C|Copiar|Permissao para copia"           ,"C|Copiar|Autorizacion para copia"            ,"C|Copy|Permission to copy"})
	//Criacao das tabelas
	For nTab := 1 To nLenTab
		For nItem := 1 To Len(aTabelas[nTab])
			If !(SX5->(DbSeek(cFilSX5 + aTabelas[nTab,nItem,1] + aTabelas[nTab,nItem,2])))
				RecLock("SX5",.T.)
				Replace X5_FILIAL With cFilSX5
				For nCpo := 1 To Len(aTabelas[nTab,nItem])
					SX5->(FieldPut(nCpo+1,aTabelas[nTab,nItem,nCpo]))
				Next
				SX5->(MsUnLock())
			Endif
		Next
	Next
	SX5->(DbCommit())
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMAJUSTASXBบAutor  ณMarcello            บFecha ณ 01/02/2008  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCorrige a consulta padrao no SXB                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMAjustaSXB()    
	Local aArea := GetArea()
	
	DbSelectArea("SXB")
	If DBSeek("IP4   601  ")
		RecLock("SXB",.F.)
		Replace XB_CONTEM With 'IP4->IP4_SATUS <> "4"'
		MsUnLock()
		DbCommit()				
	Endif	     	

	If !DBSeek("IP4   502  ") //IP4_VRPROC (Versใo)
		RecLock("SXB",.T.)
		Replace XB_ALIAS	With "IP4"
		Replace XB_TIPO		With "5"
		Replace XB_SEQ		With "02"
		Replace XB_CONTEM	With "IP4->IP4_VRPROC"
		MsUnLock()
		DbCommit()
	ElseIf Rtrim(XB_CONTEM) <> "IP4->IP4_VRPROC"
		RecLock("SXB",.F.)
		Replace XB_CONTEM	With "IP4->IP4_VRPROC"
		MsUnLock()
		DbCommit()
	Endif	
	
	RestArea(aArea)
Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMFixSX3()บAutor  ณValdiney            บFecha ณ 29/04/2008   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCorrige campos COMBO BOX no SX3                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function BPMFixSX3()
Local aArea := GetArea()
DbSelectArea("SX3")

//Cabe็alho
If ( DBSeek("IPC07") .AND. RTrim(X3_VALID) <>'pertence("12345")')
	RecLock("SX3",.F.)
	
	Replace X3_VALID 	With 'pertence("12345")'
	Replace X3_CBOX 	With '1=Caracter;2=Numerico;3=Logico;4=Data;5=Memo'
	Replace X3_CBOXSPA 	With '1=Caracter;2=Numerico;3=Logico;4=Fecha;5=Memo'
	Replace X3_CBOXENG 	With '1=Character;2=Number;3=Logic;4=Date;5=Memo'
	
	MsUnLock()
	DbCommit()
Endif

//Rodap้
If ( DBSeek("IPE05").AND. RTrim(X3_VALID) <>'pertence("12345")' )
	RecLock("SX3",.F.)
	
	Replace X3_VALID 	With 'pertence("12345")'
	Replace X3_CBOX 	With '1=Caracter;2=Numerico;3=Logico;4=Data;5=Memo'
	Replace X3_CBOXSPA 	With '1=Caracter;2=Numerico;3=Logico;4=Fecha;5=Memo'
	Replace X3_CBOXENG 	With '1=Character;2=Number;3=Logic;4=Date;5=Memo'
	
	MsUnLock()
	DbCommit()
Endif
         
  
If (DBSeek("IPE14").AND. RTrim(X3_USADO) <> X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO 	With X3_USADO_EMUSO
	
	MsUnLock()
	DbCommit()
Endif  
     
      
If (DBSeek("IPB06") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO 	With X3_USADO_NAOUSADO
	
	MsUnLock()
	DbCommit()
Endif      


If ( DBSeek("IPC14") .AND. RTrim(X3_CBOX) <> 'G=Get;C=Combo')
	RecLock("SX3",.F.)
	
	Replace X3_VALID 	With 'pertence("GC")'
	Replace X3_CBOX 	With 'G=Get;C=Combo'
	Replace X3_CBOXSPA 	With 'G=Get;C=Combo'
	Replace X3_CBOXENG 	With 'G=Get;C=Combo'
	
	MsUnLock()
	DbCommit()
Endif

/*Inicio do Remove o campo variแvel*/
If ( DBSeek("IPC13") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO	With X3_USADO_NAOUSADO
		
	MsUnLock()
	DbCommit()
Endif          

If ( DBSeek("IPD11") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO	With X3_USADO_NAOUSADO
		
	MsUnLock()
	DbCommit()
Endif 

If ( DBSeek("IPE11") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO	With X3_USADO_NAOUSADO
		
	MsUnLock()
	DbCommit()
Endif 
/*Fim do Remove o campo variแvel*/
                            
     
/*Inicio do Remove Combo Item*/
If ( DBSeek("IPD12") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO	With X3_USADO_NAOUSADO
		
	MsUnLock()
	DbCommit()
Endif  

If ( DBSeek("IPD13") .AND. RTrim(X3_USADO) == X3_USADO_EMUSO )
	RecLock("SX3",.F.)
	
	Replace X3_USADO	With X3_USADO_NAOUSADO
		
	MsUnLock()
	DbCommit()
Endif  

/*Fim do Remove Combo Item*/

RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMVerUPD   บAutor  ณMarcello            บFecha ณ 31/03/2008  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se os programas de atualizacao foram executados      บฑฑ
ฑฑฬออออออออออุอออออออออออออออ-ออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMVerUPD()
	Local nG   := 0
	Local nH   := 0
	Local cMsg := ""
	Local lRet := .F.
	Local aUPD := {}

    /*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณPrimeira atualizacao - UPDCFD()ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	*/
	// Verificacao da existencia dos novos campos*/
	lRet := IP6->(FieldPos("IP6_TIPO")) > 0
	lRet := lRet .And. (IP7->(FieldPos("IP7_ORDEM"))  > 0)
	lRet := lRet .And. (IPA->(FieldPos("IPA_RESULT")) > 0)
	lRet := lRet .And. (IPK->(FieldPos("IPK_EVENTO")) > 0)
	lRet := lRet .And. (IPK->(FieldPos("IPK_GRPPRC")) > 0)
	If !lRet
		Aadd(aUPD,"UPDBPM")
	Endif
    /*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณMontagem e exibicao da mensagemณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	*/
	If !Empty(aUPD)
		cMsg := STR0001 + " " + STR0002 + CRLF + CRLF //"A base de dados atual nใo ้ compatํvel com a versใo do sistema."###"ษ necessแria sua atualiza็ใo atrav้s da execu็ใo do(s) programa(s):"
		For nG := 1 To Len(aUPD)
			cMsg += Transform(++nH,"@B 999") +  " - " + aUPD[nG] + CRLF
		Next
		MsgStop(cMsg,"BPM - Business Process Management")
	Endif
Return(lRet)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUsrBPMExclude บAutor  ณValdiney V GOMES  บFecha ณ 18/04/2008  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o usuแrio excluํdo no configurador tem incid๊ncia บฑฑ  
ฑฑ			  em algum processo do BPM		 							     ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ BOPS 149448 - Incluํda verifica็ใo da exist๊ncia das tabelas do BPM no	 ฑฑ
ฑฑ				 SX2. 														 ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function UsrBPMExclude(cUserId)
	Local oLocator := Nil
	Local lRet := .T. 
	
	If ( AliasInDic("IPN") )	 
		oLocator 	:= BPMUserLocator():New(cUserId)
		lRet 		:= !oLocator:IsUser() 
		oLocator:Free()	
    EndIf   

Return lRet 
