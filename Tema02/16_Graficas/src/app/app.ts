import { Component, signal } from '@angular/core';
import { GraficaComponent } from './grafica-component/grafica-component';

@Component({
  imports: [GraficaComponent],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('16_Graficas');
}
