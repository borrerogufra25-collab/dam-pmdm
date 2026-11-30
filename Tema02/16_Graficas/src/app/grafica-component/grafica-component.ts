import { Component } from '@angular/core';
import { Color, NgxChartsModule, ScaleType } from '@swimlane/ngx-charts';

@Component({
  selector: 'app-grafica-component',
  imports: [NgxChartsModule],
  templateUrl: './grafica-component.html',
  styleUrl: './grafica-component.css',
})
export class GraficaComponent {
  protected readonly datos = [
    { name: 'TypeScript', value: 85 },
    { name: 'Python', value: 72 },
    { name: 'Java', value: 58 },
    { name: 'C#', value: 41 },
    { name: 'PHP', value: 27 },
  ];

  protected readonly mostrarEjeX = true;
  protected readonly mostrarEjeY = true;
  protected readonly mostrarLeyenda = false;
  protected readonly mostrarEtiquetasX = true;
  protected readonly mostrarEtiquetasY = true;
  protected readonly etiquetaX = 'Lenguaje';
  protected readonly etiquetaY = 'Popularidad';

  protected readonly colores: Color = {
    name: 'colores',
    selectable: true,
    group: ScaleType.Ordinal,
    domain: ['#5AA454', '#A10A28', '#C7B42C', '#3F7CAC', '#AAAAAA'],
  };

  protected onSelect(evento: unknown): void {
    console.log('Elemento seleccionado:', evento);
  }
}
