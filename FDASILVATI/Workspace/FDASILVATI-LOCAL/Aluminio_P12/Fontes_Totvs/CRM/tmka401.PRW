#INCLUDE "PROTHEUS.CH"
//#INCLUDE "TMKA401.CH"          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMKA401   ºAutor  ³Vendas Clientes     º Data ³  31/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclusao da tabela I5 - Processos CRM						  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGATMK                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKA401()

Local aArea	   		:= GetArea()					// Salva posicionamento atual
Local aDados		:= {}							// Guarda os dados que serao gravados na tabela I5
Local nAuxFor		:= 0							// Auxiliar do For Next

aDados := {	{"000001", "Suspect Desqualificado"								},;
			{"000002", "Suspect qualificado com oportunidade e reserva"		},;
			{"000003", "Suspect Qualificado sem oportunidade"				},;
			{"000004", "Inclusao do Suspect"								},;
			{"000005", "Inclusao do Suspect com reserva"					},;
			{"000006", "Inclusao da oportunidade"							},;
			{"000007", "Exclusao da oportunidade"							},;
			{"000008", "Encerramento da oportunidade"						},;
			{"000009", "Reprovacao da Proposta"								},;
			{"000020", "Evento - Contato Compareceu"						},;
			{"000021", "Evento - Contato nao Compareceu"					},;
			{"000022", "Rodizio com vendedor definido - Reserva"			},;
			{"000023", "Rodizio sem vendedor definido"						}}
			
DbSelectArea("SX5")
DbSetOrder(1)

If Len(aDados) > 0
	For nAuxFor := 1 to Len(aDados)
		If !DbSeek(xFilial("SX5") + "I5" + aDados[nAuxFor][1])
			Reclock("SX5",.T.)

			Replace SX5->X5_FILIAL	With xFilial("SX5")
			Replace SX5->X5_TABELA	With "I5"
			Replace SX5->X5_CHAVE	With aDados[nAuxFor][1]
			Replace SX5->X5_DESCRI	With aDados[nAuxFor][2]
			Replace SX5->X5_DESCSPA	With aDados[nAuxFor][2]
			Replace SX5->X5_DESCENG	With aDados[nAuxFor][2]
		
			SX5->( MsUnlock() )
		Endif
	Next
Endif
RestArea(aArea)
Return