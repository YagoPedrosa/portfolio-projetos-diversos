from kivymd.app import MDApp
from kivy.lang import Builder
from kivy.core.window import Window
from kivy.uix.screenmanager import ScreenManager, Screen

class TelaPrincipal(Screen):
    def verificar_login(self):
        email = self.ids.email.text
        senha = self.ids.senha.text
    
        if email == "teste@email.com" and senha == "1234567":
            self.manager.current = "controle"
        else:
            self.ids.mensagem.text = "Login Inválido!"

class TelaControle(Screen):
    pass

class Principal(MDApp):
    Window.size = (340, 640)

    def build(self):
        sm = ScreenManager()
        sm.add_widget(TelaPrincipal(name="principal"))
        sm.add_widget(TelaControle(name="controle"))

        return Builder.load_file('controle.kv')

Principal().run()
