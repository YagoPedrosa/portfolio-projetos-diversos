from kivymd.app import MDApp 
from kivy.lang import Builder
from kivy.core.window import Window

KV = '''

        
'''
class Principal(MDApp):
        Window.size = (340, 640)
        def build(self):
                return Builder.load_file('janela\opa.KV')

Principal().run()	
