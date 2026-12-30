---
title: "Breakdown Voltage of Electrode Arrangements in Vacuum Circuit Breakers"
format:
  html:
    toc: true
    self-contained: true
jupyter: python3
---

```{python}
#| label: impostazioni-grafici
#| include: false

import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Circle, Polygon, FancyBboxPatch

plt.rcParams.update({"font.size": 9, "figure.dpi": 120})

def pulisci(ax):
    ax.spines[["top", "right"]].set_visible(False)
    ax.grid(alpha=.18)

def U_rough(Ra, s):
    # Ra numerico in micrometri; s numerico in millimetri.
    # Risultato numerico in kV.
    return 72.6 * s**0.35 * Ra**(-0.15)

def U_area_gap(s, S):
    # Modello combinato a Ra = 0,6 micrometri.
    # s in mm, S in cm2; risultato in kV.
    return 152.8 * S**(-0.16) * s**0.35

def Eb_area(S):
    # Campo di breakdown in kV/mm, S numericamente in cm2.
    return 34.2 * S**(-0.16)

def Eb_okawa(S):
    # Campo di breakdown in kV/mm; S numericamente in cm2.
    return 58.0 * S**(-0.25)
```

IEEE Transactions on Dielectrics and Electrical Insulation Vol. 10, No. 4; August 2003  
557

# Breakdown Voltage of Electrode Arrangements in Vacuum Circuit Breakers

Ulf Schümann, Stefan Giere and Michael Kurrat  
TU Braunschweig, Institute of High Voltage and Electric Power Systems  
Schleinitzstr.23, 38106 Braunschweig, Germany

## ABSTRACT

The prediction of HV strength of electrode arrangements in vacuum is complex. A comparison of experimental results from different labs is quite difficult, because they are influenced by a wide range of parameters like electrode material, surface finish, surface area, conditioning state of the surface and the geometry of the electrode arrangement. The aim of this work is to find an empirical relation between the breakdown voltage and different electrodes parameters. Shielding arrangements and main contacts of vacuum tubes are of particular interest. For this purpose, models of contacts and shield electrodes made of stainless steel are stressed with lightning impulse voltage. Several methods of surface finishing are applied to obtain reproducible conditions. The experimental results and deliberations for an empirical approach are presented. In addition the results are related to numerical field calculations.

Index Terms — Area effect, dielectric strength, tube design, surface condition.

## 1 INTRODUCTION

VACUUM circuit-breakers are commonly used in medium-voltage switchgear because of their excellent interrupting capabilities and dielectric withstand values [1]. Why not use the benefits of vacuum for HV applications? Of course the more severe HV demands will reveal some weak points in vacuum tubes, which are still insignificant for medium-voltage applications. Apart from the ability to interrupt fault currents, the dielectric strength of electrodes and shield arrangements has to be increased.

Figure 1 illustrates which particular parts of the vacuum circuit-breaker construction are involved. Optimisation of dielectric strength requires knowledge to predict the breakdown voltages of such electrode arrangements. Therefore electrode material properties influencing the dielectric strength have to be investigated. As a first step, the properties of stainless steel electrodes are determined for the two scopes (Figure 1).

The electrode arrangements are installed in a vacuum test vessel (Figure 2). After evacuation, a pressure of $2 \cdot 10^{-4} \mathrm{~Pa}$ is reached in the test vessel. Below $2 \cdot 10^{-2} \mathrm{~Pa}$ the pressure is unlikely to have any more effect on the breakdown voltage [2].

The electrode arrangements are reproductions of the vacuum circuit-breaker design and the two simplified models (Figure 3) are installed and tested in the vacuum test vessel:

- coplanar electrodes with different outer diameter (da) and a semicircular rounding of $5\mathrm{mm}$.
- shield electrodes with ring radii of 2, 5 and $8\mathrm{mm}$.

```{python}
#| echo: false
#| fig-cap: "Figura 1 — Ricostruzione vettoriale dello schema, non pixel originali."

fig, ax = plt.subplots(figsize=(7, 4))
ax.set_xlim(0, 12); ax.set_ylim(0, 8); ax.set_aspect("equal"); ax.axis("off")
# Involucro e feedthrough ceramici
ax.add_patch(Polygon([[1,4],[2,6.5],[4,6.5],[4.5,7.2],[7.5,7.2],[8,6.5],
                      [10,6.5],[11,4],[10,1.5],[8,1.5],[7.5,.8],[4.5,.8],
                      [4,1.5],[2,1.5]], closed=True, fill=False, lw=2))
ax.add_patch(Rectangle((.5,3.7),11, .6, fill=False, hatch="//"))
# Contatti e schermi
for x in (5.2,6.3):
    ax.add_patch(Rectangle((x,2.8),.22,2.4,color="0.35"))
ax.plot([4.7,7.3],[5.7,5.7],"k-",lw=5)
ax.plot([4.7,7.3],[2.3,2.3],"k-",lw=5)
# Ingrandimenti
ax.add_patch(Circle((2.5,1),1.15,fill=False,ls="--"))
ax.add_patch(Rectangle((1.55,.8),1.9,.4,color="0.5"))
for x in (2.15,2.75): ax.add_patch(Rectangle((x,.45),.15,1.1,color="0.25"))
ax.text(2.5,2.5,"Contatti principali",ha="center")
ax.add_patch(Circle((9.5,1),1.15,fill=False,ls="--"))
xx=np.linspace(8.5,10.5,100)
ax.plot(xx,1+.45*np.cos((xx-8.5)*np.pi),lw=3,color="0.3")
ax.text(9.5,2.5,"Schermo",ha="center")
ax.text(6,7.65,"Ricostruzione schematica di involucro, contatti e schermi",ha="center")
plt.show()
```

Figure 1. Schematic arrangement of the shield and the main contacts in a vacuum circuit-breaker (with partial enlargements).

Manuscript received on 22 July 2001, in final form 7 March 2003.  
1070-9878/1/\$17.00 © 2003 IEEE  
557

Schümann et al.: Breakdown Voltage Of Electrode Arrangements in Vacuum Circuit Breakers

```{python}
#| echo: false
#| fig-cap: "Figura 2 — Ricostruzione vettoriale del vaso di prova; numeri come nella legenda originale."

fig, ax = plt.subplots(figsize=(6, 5))
ax.set_xlim(-3,4); ax.set_ylim(-4,5); ax.set_aspect("equal"); ax.axis("off")
ax.add_patch(Rectangle((-1.2,1.5),2.4,3.4,fill=False,hatch="//",lw=2))  # isolatore
ax.plot([0,0],[-1,4.8],color="0.3",lw=5)                                  # stelo
ax.add_patch(Rectangle((-2,-1.5),4,3,fill=False,lw=2))                     # camera
ax.add_patch(Rectangle((-1,-.3),2,.6,fill=False))                          # assieme
ax.add_patch(Circle((-1.7,0),.25,fill=False)); ax.text(-2.5,0,"4")
ax.plot([0,-.7],[-1.5,-2.5],"k-"); ax.text(-1,-2.8,"5")
ax.add_patch(Rectangle((-1.8,-3.3),1,1,fill=False)); ax.text(-1.7,-3.7,"6")
ax.add_patch(Rectangle((.4,-3.3),1,1,fill=False)); ax.text(1.4,-3.7,"7")
ax.text(-.4,4.8,"1",fontsize=11); ax.text(1.3,3.5,"2"); ax.text(1.2,-.2,"3")
ax.text(-2.9,4.3,"Porcellana",rotation=90)
ax.text(0,-4.35,"Schema dimensionale semplificato; non in scala",ha="center")
plt.show()
```

Figure 2. Vacuum test vessel. 1, power feed; 2, porcelain bushing; 3, electrode assembly; 4, observation window; 5, ground connection; 6, turbo pump; 7, adjusting facility for electrode gap distance.

To obtain reproducible results, it is necessary to define a pre-treatment procedure for the surfaces of the electrodes before they could be tested. Here several pre-treatment methods are used. All electrodes are pre-treated mechanically with emery paper (grit 300, 500 and 1000). The electrodes are finally cleaned with isopropyl. The surface roughness $(R_{\mathrm{a}}$ [3]) varies from 0.08 to $0.6\,\mu\mathrm{m}$. The surface roughness was measured with a stylus profilometer (Hommeltester). In addition the surfaces of the shield electrodes are electro-polished with a current density of $1\,\mathrm{kA/m^2}$. A conditioning process of the electrodes through the application of a power-frequency voltage before ascertaining the dielectric strength by means of lightning impulse voltages is not utilised.

# 2 FIELD STRENGTH SIMULATION AND EFFECTIVE AREA

The concept of the area effect demands the definition of an electric active electrode area. One possibility is to determine the area stressed by the electric field of at least $90\%$ of the highest electric field strength of the whole surface. This area is defined here as the "Effective Area"

```{python}
#| echo: false
#| fig-cap: "Figura 3 — Ricostruzione vettoriale dei due profili."

fig, axs = plt.subplots(1,2,figsize=(8,4))
ax=axs[0]; ax.set_title("Main contacts"); ax.set_xlim(-2,2); ax.set_ylim(-2,2); ax.axis("off")
ax.plot([0,0],[-2,2],"k-."); ax.plot([0,1.2],[-1.5,-1.5],"k-",lw=7)
ax.plot([1.2,1.2],[.5,1.5],"k-",lw=7); ax.plot([0,1.2],[1.5,1.5],"k-",lw=7)
t=np.linspace(0,np.pi/2,30); ax.plot(1.2+.35*np.sin(t),.15+.35*np.cos(t),"k-",lw=5)
ax.text(.2,0,"coplanar\narea"); ax.text(.8,1.9,"border area")
ax.text(.5,-.8,"da/2"); ax.text(1.35,.4,"R5")
ax=axs[1]; ax.set_title("Shield electrodes"); ax.set_xlim(-2,2); ax.set_ylim(-2,2); ax.axis("off")
ax.add_patch(Rectangle((-1.6,1.4),3.2,.3,color="0.4"))
ax.add_patch(Rectangle((-1.6,-1.7),3.2,.3,color="0.4"))
ax.add_patch(Rectangle((-.25,-1.5),.5,3,color="0.65"))
for y in (1,-1):
    ax.add_patch(Rectangle((-1.5,y-.12),1.2,.24,color="0.2"))
    ax.add_patch(Rectangle((.3,y-.12),1.2,.24,color="0.2"))
ax.text(0,.1,"Cu",ha="center"); ax.text(0,-2,"Al"); ax.text(0,1.9,"Al")
ax.annotate("",xy=(0,-1),xytext=(0,2),arrowprops=dict(arrowstyle="<->"))
plt.show()
```

Figure 3. Coplanar-profiles (field strength intensification at critical points) and shield electrodes.

$(S_{\mathrm{eff}})$ [4]. With the knowledge of this theory we carried out numerical field simulations for both arrangements.

The coplanar profile has the advantage of a homogeneous field distribution. However, a critical point (Figure 3) exists at the border area. At this point the electric field strength is increased according to the homogeneous field strength of the coplanar area.

A two-dimensional axis-symmetric finite element calculation of the electrical field distribution is shown in Figure 4. Because of the rough illustration of the field strength in Figure 4 the field distribution values along the path on the surface of the electrodes are shown detailed in Figure 5.

The effective area for the coplanar main contacts is shown in Table 1 as a result of the simulations. For this

1070-9878/1/\$17.00 © 2003 IEEE

IEEE Transactions on Dielectrics and Electrical Insulation
Vol. 10, No. 4; August 2003  
559

```{python}
#| echo: false
#| fig-cap: "Figura 4 — Ricostruzione schematica del campo: concentrazione al bordo e zona quasi uniforme."

x=np.linspace(0,60,300); y=np.linspace(0,40,200); X,Y=np.meshgrid(x,y)
E=10+1.2*np.exp(-((X-48)/3)**2)*(np.exp(-Y/16)+np.exp(-(40-Y)/16))
fig,ax=plt.subplots(figsize=(7,3.5))
im=ax.imshow(E,origin="lower",extent=[0,60,0,40],cmap="Greys",aspect="auto")
ax.plot([0,50],[5,5],"w--",lw=2); ax.text(18,6,"path",color="white")
ax.text(3,34,"100 kV"); ax.text(22,20,"gap ≈ 10 mm"); ax.text(45,14,"massimo al bordo")
ax.set_xlabel("coordinata longitudinale (mm)"); ax.set_ylabel("coordinata trasversale (mm)")
plt.colorbar(im,ax=ax,label="campo simulato schematico (kV/mm)")
plt.show()
```

Figure 4. Field strength pattern of the coplanar electrodes. In this case a gap distance of 10 mm and an applied voltage of 100 kV.

```{python}
#| echo: false
#| fig-cap: "Figura 5 — Ricostruzione mediante la funzione interpolante approssimata riportata più sotto."

x=np.linspace(0,53,700)
E=np.piecewise(x,[x<=45,(x>45)&(x<47),x>=47],
    [10,lambda z:10-((z-45)**3)/4+3*((z-45)**2)/4,
     lambda z:8+3*np.cos(np.pi*(z-47)/6)])
fig,ax=plt.subplots(figsize=(7,3.8))
ax.plot(x,E,"k-",lw=2); ax.axhline(10,color="0.4",ls="--")
ax.axhline(9.9,color="0.4",ls=":"); ax.axvline(48.7,color="0.4",ls=":")
ax.text(12,10.4,"campo quasi uniforme ≈ 10 kV/mm")
ax.text(47,11.2,"Emax ≈ 11",ha="center"); ax.text(42,7.5,"E > 90% Emax")
ax.set(xlabel="path on the surface (mm, ricostruzione)",ylabel="field strength (kV/mm)",ylim=(4.5,12))
pulisci(ax); plt.show()
```

Figure 5. Electric field distribution along the path of Figure 4 for an applied voltage of 100 kV. Gap distance = 10 mm and d = 100 mm.

special arrangement the variation of the effective area results from the different electrodes diameter (dₑ). We note that the effective area is equal to the electrode surface area. An additional result of the simulation leads to the conclusion that the influence of the gap length relating to the effective area is insignificant for the coplanar electrodes.

The situation for the shield electrodes is more complicated, because of the more inhomogeneous electric field

Table 1. Effective area for the coplanar main contacts dependent on the diameter of the electrodes.

| main contact - (coplanar profile) |   |
| --- | --- |
| dₑ/mm | S_{eff}/cm² |
| 30 | (π·da²)/4 = 7.07 |
| 40 | 12.57 |
| 50 | 19.63 |
| 80 | 50.27 |
| 100 | 78.54 |

```{python}
#| echo: false
#| fig-cap: "Figura 6 — Ricostruzione schematica della concentrazione del campo nello schermo."

x=np.linspace(0,40,300); y=np.linspace(0,35,220); X,Y=np.meshgrid(x,y)
E=1+9*np.exp(-((X-19)/3.2)**2-((Y-12)/3.5)**2)+5*np.exp(-((X-22)/6)**2-((Y-16)/7)**2)
fig,ax=plt.subplots(figsize=(6,4))
ax.contourf(X,Y,E,14,cmap="Greys_r")
ax.add_patch(Rectangle((0,7),18,3,color="0.2")); ax.add_patch(Rectangle((18,10),4,8,color="0.2"))
ax.text(1,14,"elettrodo"); ax.text(25,21,"campo più intenso\nin prossimità dell'anello")
ax.set(xlabel="coordinate ricostruite",ylabel="coordinate ricostruite")
plt.colorbar(ax=ax); plt.show()
```

Figure 6. Field strength pattern of the model arrangement for sizing the shield radii. Radius of 5 mm and an electrode gap of 15 mm (field strength values for 100 kV, two-dimensional axisymmetric calculation).

distribution, which is illustrated for one shielding electrode arrangement in Figure 6.

Figure 7 represents the electric field strength along the surface of the shielding electrode for different gap distances, (s). The path is defined from inside of the bottom ring electrode to the outside. Due to the geometrical arrangement of the shield electrodes, the maximum value of the field strength at the bottom electrode moves from the mid-point of the ring towards the interior of the ring electrode as the gap distance (s) increases. In addition, it is clearly apparent from the patterns that, with larger electrode gaps the maximum value of field strength falls and the distribution of field strength becomes more homogenous. Due to this the Effective Area is larger than for the case of small gap distances. This is in contrast to the results of the coplanar main electrodes.

An increase of gap distance or shield radius yields a lower electric field strength, but a higher effective area.

```{python}
#| echo: false
#| fig-cap: "Figura 7 — Curve gaussiane di approssimazione, non punti originali digitalizzati."

x=np.linspace(0,16,500)
curves=[("s = 5 mm",6+16.5*np.exp(-((x-8)/6.5)**2)),
        ("s = 10 mm",5.5+8.5*np.exp(-((x-6)/7)**2)),
        ("s = 20 mm",5+4.2*np.exp(-((x-5.5)/8)**2))]
fig,ax=plt.subplots(figsize=(7,4))
for label,y in curves: ax.plot(x,y,label=label,lw=2)
ax.set(xlabel="distance on the ring electrode (mm)",ylabel="field strength (kV/mm)",ylim=(4,25))
pulisci(ax); ax.legend(); plt.show()
```

Figure 7. Field strength along the surface of the bottom ring (r = 5 mm) of the shield arrangement with different gaps between the ring electrodes.

1070-9878/1/\$17.00 © 2003 IEEE  
559

Schümann et al.: Breakdown Voltage Of Electrode Arrangements in Vacuum Circuit Breakers

```{python}
#| echo: false
#| fig-cap: "Figura 8 — Schema qualitativo delle due dipendenze opposte; valori normalizzati."

s=np.linspace(.6,2.5,200)
fig,axs=plt.subplots(1,2,figsize=(8,3.5))
axs[0].plot(s,s**(-.7),"k-",lw=2); axs[0].set(xlabel="s/s0 (parametro geometrico)",ylabel="Emax / Emax(s0)",title="Il campo massimo diminuisce")
axs[1].plot(s,s**(.5),"k-",lw=2); axs[1].set(xlabel="s/s0 (parametro geometrico)",ylabel="Seff / Seff(s0)",title="L'area efficace aumenta")
for ax in axs: pulisci(ax)
plt.tight_layout(); plt.show()
```

Figure 8. Simulation results for maximum field strength and effective area at the bottom shield ring electrode.

The latter one decreases the breakdown voltage. This seems to be a task for an optimisation process. These contrary dependencies are shown in Figure 8.

# 3 BREAKDOWN VOLTAGE MEASUREMENTS

The dielectric tests on the electrode arrangements were performed with lightning impulse voltages (1.2/50 $\mu$s). For the two electrodes systems, the main contacts and shield electrodes, the operational sequence for determination of breakdown voltage is different.

For the main contact profile a typical peak voltage measurement series is shown in Figure 9. This series contains the result for a coplanar profile with an effective area of $78.54\,\mathrm{cm}^2$ and a gap distance of $10\,\mathrm{mm}$.

The dielectric tests are carried out by the up and down method [5]. Finally the breakdown voltage of the test series is the mean value of all measured breakdown voltages $(U_b)$. All breakdown voltages in the example are in the range of $145\,\mathrm{kV}$ to $180\,\mathrm{kV}$. The mean value is $165\,\mathrm{kV}$.

```{python}
#| echo: false
#| fig-cap: "Figura 9 — Serie sintetica compatibile con intervallo 145–180 kV e media 165 kV."

Ub=np.array([160,160,165,165,170,175,180,145,160,170]); n=np.arange(1,len(Ub)+1)
fig,ax=plt.subplots(figsize=(7,3.5))
ax.plot(n,Ub,"o-",color="0.2"); ax.axhline(165,color="0.3",ls="--",label="media = 165 kV")
ax.set(xlabel="sequenza delle prove (indice sintetico)",ylabel="tensione di breakdown (kV)",ylim=(135,190))
pulisci(ax); ax.legend(); plt.show()
```

For the shield electrodes the sequence to determine the breakdown voltage is different. The strength limit is ascertained by increasing the voltage in steps of $5 - 10\,\mathrm{kV}$ whereby every voltage level is checked by 3 hold values until a breakdown occurs. After the breakdown the procedure is repeated several times to be sure that the highest voltage value is reached. The highest step for which 3 hold values are ascertained is designated as the strength limit (Figure 10).

```{python}
#| echo: false
#| fig-cap: "Figura 10 — Sequenza procedurale illustrativa: tre applicazioni per livello, poi breakdown."

levels=np.repeat([140,150,160,170,180],3); n=np.arange(1,len(levels)+2)
U=np.r_[levels,190]
fig,ax=plt.subplots(figsize=(7,3.5))
ax.step(n,U,where="post",color="0.2"); ax.scatter(n,U,s=12)
ax.axhline(180,color="0.4",ls="--",label="ultimo livello con 3 hold values: 180 kV (esempio)")
ax.scatter([n[-1]],[190],marker="x",s=70,color="red",label="breakdown successivo")
ax.set(xlabel="numero dell'applicazione (esempio)",ylabel="tensione applicata (kV)",ylim=(125,205))
pulisci(ax); ax.legend(fontsize=8); plt.show()
```

The plots in Figure 11 show for the coplanar profile a good coherence between the measurement and an empirical approach like [6]:

$$
U_b(s) = f \cdot s^{\alpha}, \tag{1}
$$

where $f$ and $\alpha$ are parameters depending on the geometry of the coplanar profile and $s$ is the gap length. In this case the surface condition has no effect on the typical curves but there is an effect on the values of the parameters $f$ and $\alpha$. The single points in the plot are the mean values of the last ten breakdown values of the test sequence (Figure 9).

The results of the breakdown tests with the shield electrodes radii of 2, 5 and $8\,\mathrm{mm}$ are shown in Figure 12 (test sequence of Figure 10). Here too the decrease in dielectric strength with increasing ring electrode gap is evident. The dependency is of the same matter like equation (1). Whereas the dielectric strength still increases significantly when the ring radius is increased from 2 to $5\,\mathrm{mm}$, there is no increase in the dielectric strength at radius $8\,\mathrm{mm}$ compared with radius $5\,\mathrm{mm}$.

```{python}
#| echo: false
#| fig-cap: "Figura 11 — Curve del modello combinato ricavato nel testo, per Ra = 0,6 micrometri."

s=np.linspace(5,20,200)
Svals=[7.07,19.63,50.27,78.54]
fig,ax=plt.subplots(figsize=(7,4))
for S in Svals: ax.plot(s,U_area_gap(s,S),lw=2,label=f"S eff = {S} cm²")
ax.set(xlabel="gap distance s (mm)",ylabel="Ub stimata (kV)"); pulisci(ax); ax.legend(); plt.show()
```

```{python}
#| echo: false
#| fig-cap: "Figura 12 — Schema qualitativo; non rappresenta valori sperimentali digitalizzati."

x=np.linspace(5,30,200)
fig,ax=plt.subplots(figsize=(7,4))
ax.plot(x,42*x**.45,label="r = 2 mm (tendenza)",lw=2)
ax.plot(x,58*x**.42,label="r = 5 mm (tendenza)",lw=2)
ax.plot(x,57.5*x**.42,"--",label="r = 8 mm (simile a r = 5 mm)",lw=2)
ax.set(xlabel="gap (mm)",ylabel="withstand voltage — scala soltanto illustrativa")
ax.text(15,80,"Coefficienti scelti solo per visualizzare le tendenze;\nnon usare questi valori numerici per calcoli.",fontsize=8)
pulisci(ax); ax.legend(fontsize=8); plt.show()
```

```{python}
#| echo: false
#| fig-cap: "Figura 11, pannello analitico aggiuntivo — Curve U(s) per le aree della Tabella 1."

# Il grafico già visualizzato sopra contiene le curve numeriche di U_area_gap.
# Questo riquadro riporta direttamente i parametri numerici utilizzati.
import pandas as pd
pd.DataFrame({"Seff_cm2":Svals,
              "f_nel_modello":[round(152.8*S**(-.16),2) for S in Svals]}).to_markdown(index=False)
```

Figure 9. Typical peak voltage measurement series.

Figure 10. Typical test sequence for determination of breakdown value for shield electrodes.

Figure 11. Breakdown voltage as a function of the gap distance. Parameter is the effective area.

1070-9878/1/\$17.00 © 2003 IEEE

IEEE Transactions on Dielectrics and Electrical Insulation  
Vol. 10, No. 4; August 2003  
561

Figure 12. Withstand voltage of the ring electrodes in relation to the contact gap and the radius of the ring electrodes (stainless steel).

Additionally we investigated the influence of the surface roughness on the breakdown behaviour for the coplanar profiles. The surface roughness of these electrodes is adjusted to reproducible states by emery paper of different grids. Details of the surface condition $(R_{a})$ was obtained by the profilometer. Figure 13 describes the dependency between the surface roughness and the breakdown voltage. When the surface roughness increases the breakdown voltage decreases for all gap distances in the same manner. For this special geometry it is possible to give an empirical approach of the form

$$
U _ {b} \left(R _ {a}, s\right) = b (s) \cdot R _ {a} ^ {\zeta (s)} \tag {2}
$$

where the parameter $\zeta(s)$ is nearly constant for all gap distances. Due to this the parameter $b(s)$ shows a dependency from the gap distance in the form of equation (1)

$$
b (s) = 72.6 \mathrm{kV} \cdot s^{0.35} \tag {3}
$$

so we obtain a relation between $f$ and $R_{a}$ in the form of

$$
f \left(R _ {a}\right) = 72.6 \mathrm{kV} \cdot R _ {a}^{-0.15} \tag {4}
$$

Equation (4) is only valid for our coplanar electrode combination. The constant factor of $72.6\mathrm{kV}$ varies with many other parameters.

```{python}
#| echo: false
#| fig-cap: "Figura 13 — Curve ottenute dalle equazioni (2)–(4) dell'articolo."

Ra=np.linspace(.08,.6,300)
fig,ax=plt.subplots(figsize=(7,4))
for s in (5,10,15,20): ax.plot(Ra,U_rough(Ra,s),lw=2,label=f"s = {s} mm")
ax.set(xlabel="surface roughness Ra (micrometri)",ylabel="Ub stimata (kV)")
pulisci(ax); ax.legend(); plt.show()
```

Figure 13. Breakdown voltage as a function of the surface condition. Parameter is the gap distance. For every curve the approach in form of equation (2) is given.

# 4 COMPARISON WITH RESULTS FROM PREVIOUS STUDIES

A lot of scientific work concerning the breakdown behaviour of vacuum tubes was reported on the influence of the area effect. It is well known that the electrode area influences the dielectric strength in vacuum. With increasing area the dielectric strength decreases because of the existence of more micro-protrusions and particles which could initiate breakdown [2]. The statistically justified and empirical approach has also the form of equation (5) [4]

$$
U _ {b} = k \cdot \left(\frac {S _ {\text {eff}}}{\mathrm {cm} ^ {2}}\right) ^ {N} \tag {5}
$$

$k$ and $N$ are material and geometrical constants which are also dependent from the surface roughness.

Experiments on the area effect carried out elsewhere have revealed the following mathematical relationship between the breakdown field strength $(E_{b})$ and the effective area $(S_{\mathrm{eff}})$ for stainless steel and a wide range of geometrical arrangements [4]

$$
E _ {b} = 580 \frac {\mathrm{kV}}{\mathrm{cm}} \cdot \left(\frac {S _ {\text {eff}}}{\mathrm{cm} ^ {2}}\right) ^ {-0.25} \tag {6}
$$

Equation (6) takes into account that the field enhancement factor is known for the geometry and the surface roughness. The present results should be compared with those of former investigations [4] to get an impression about the possibilities of withstand-voltage-prediction for electrode arrangements in vacuum. In Figure 14 the breakdown voltages of coplanar electrodes with different diameters are presented in relation to the effective area. The surface condition was constant for all electrode arrangements. The surface roughness amounts to $0.6\mu \mathrm{m}$. A trend plot for the different measurements shows the same dependency like equation (5). The coefficient of correlation has a value close to unity. $K$ has a value of 34.2 kV/mm and $N$ a value of 0.16. This kind of regression was studied before by Okawa [4]. His curves are of the same kind, but the constants are higher. Perhaps the surface

```{python}
#| echo: false
#| fig-cap: "Figura 14 — Legge di potenza numerica derivata da K e N; punti = valori della Tabella 1."

S=np.linspace(5,85,300); St=np.array([7.07,12.57,19.63,50.27,78.54])
fig,ax=plt.subplots(figsize=(7,4))
ax.plot(S,Eb_area(S),"k-",lw=2,label="34,2 · S^-0,16")
ax.scatter(St,Eb_area(St),color="black",label="S della Tabella 1, valutati sul modello")
ax.set(xlabel="effective area S (cm²)",ylabel="breakdown field strength (kV/mm)")
pulisci(ax); ax.legend(); plt.show()
```

Figure 14. Breakdown field strength as a function of the effective area and constant surface conditions. (gap distance $10\mathrm{mm}$).

1070-9878/1/\$17.00 © 2003 IEEE  
561

Schümann et al.: Breakdown Voltage Of Electrode Arrangements in Vacuum Circuit Breakers

```{python}
#| echo: false
#| fig-cap: "Figura 15 — Curva numerica di Okawa; banda grigia soltanto indicativa per i risultati più alti degli schermi."

S=np.logspace(1,3,300); y=Eb_okawa(S)
fig,ax=plt.subplots(figsize=(7,4))
ax.loglog(S,y,"k-",lw=2,label="Okawa: Eb = 58·S^-0,25 (kV/mm)")
ax.fill_between(S,1.1*y,1.35*y,color="0.75",alpha=.6,
                label="banda visiva non sperimentale: posizione possibile sopra il riferimento")
ax.set(xlabel="effective area S (cm², scala logaritmica)",ylabel="breakdown field strength (kV/mm)")
ax.text(18,29,"I coefficienti degli schermi non sono\nforniti numericamente nel testo.",fontsize=8)
pulisci(ax); ax.legend(fontsize=8); plt.show()
```

Figure 15. Breakdown field strength vs. effective area for stainless steel.

condition of the electrodes was much better (Figure 13) and the breakdown voltage measurement sequence may be different. In contrast with this result the values of the shield electrodes (Figure 15) are higher than the comparison curve by Okawa.

The shield electrodes are electro-polished to remove micro-protrusions; due to this step the surface finish is much better as the coplanar electrodes. However, the comparison curve [4] may be used to get first electric field strength results for electrode arrangements in vacuum with uncertainty. It is obvious that in this case the values  $k$  and  $N$  show a strong dependency on the surface finish and the sequence of determination of the breakdown voltage.

# 5 CONCLUSION

THE experimental results show that the area effect is valid for electrode arrangements in vacuum. The knowledge concerning the parameters  $k$  and  $N$  is important for the design of vacuum tubes or electrode arrangements.

For the main contacts the HV strength decreases with growing electrode diameter. The measurement indicates a strong influence of the surface roughness  $(R_{a})$  on the HV strength. Smoother surface conditions lead to a higher dielectric strength, as would be expected.

The results of the shield electrodes indicate the existence of an optimum shield electrode radius for dielectric strength of the investigated arrangement. The one with a  $5\mathrm{mm}$  ring radius at the ends of the shield showed the best HV strength.

In order to increase the HV strength of shield electrodes it is more effective to increase the gap between the electrodes than to enlarging the electrode radius.

# REFERENCES

[1] P. G. Slade, "Vacuum Interrupters: The New Technology for Switching and Protecting Distribution Circuits", IEEE Transactions on Industry Applications, Vol. 33, pp. 1501-1511, 1997.

[2] R. V. Latham, High Voltage Vacuum Insulation—Basic Concepts and Technological Practise, Academic Press, London, 1995.  
[3] ISO 4288: Geometrical Product Specification (GPS) — Surface Texture: Profile Method—Rules and Procedures for Assessment of Surface Texture, 1996.  
[4] M. Okawa, T. Shiori, H. Okubo and S. Yanubu, "Area Effect on Electric Breakdown of Copper and Stainless Steel Electrodes in Vacuum", IEEE Trans. EI, Vol. 23, pp. 77-81, 1988.  
[5] A. Kuchler, Hochspannungs-Technik, VDI-Verlag GmbH, Düsseldorf, 1996.  
[6] P. Sentker, The Electric Strength of Multiple Breaks in High Vacuum, Thesis, TU-Braunschweig, 1998.

Ulf Schümann was born in 1970. He graduated in Electrical Engineering (Dipl.-Ing.) from the Technical University of Braunschweig in 1998. Since 1998 he has been a member of the HVe and Electric Power Systems at the Technical University of Braunschweig. His research activities are the dielectric strength of electrodes in vacuum.

Stefan Giere was born in 1970. He graduated in Electrical Engineering (Dipl.-Ing.) from the Technical University of Braunschweig in 1996. He spent two years at Siemens AG/Berlin working on HV vacuum tubes. From 1999 to 2001 he was a member of the Institute of HV and Electric Power Systems at the Technical University of Braunschweig. His research activities were the dielectric strength of electrodes in vacuum. Since 2002 he has been employed at Siemens AG/Berlin again and is working on HV switchgear.

Michael Kurrat (M'02) was born in 1963. He graduated in Electrical Engineering (Dipl.-Ing.) in 1988 and received his Ph.D. in 1993 from the University of Dortmund, Germany. He was engaged at the Felten and Guilleaume switchegar division in Krefeld, Germany. Since 2001 he has been Professor of the Institute for HV Technology and Electric Power Systems at the Technical University of Braunschweig, Germany.

This paper is based on a presentation given at the 20th ISDEIV conference, Tours, France 1-5 July 2002.

1070-9878/1/\$17.00 © 2003 IEEE

---

# Guida integrativa: che cosa mostrano i grafici e quali funzioni hanno

## 1. Come leggere correttamente le grandezze

Nel testo che segue:

- $U_b$ è la **tensione di breakdown**, normalmente in $\mathrm{kV}$;
- $s$ è la distanza geometrica fra gli elettrodi, in $\mathrm{mm}$;
- $E_b$ è il **campo di breakdown**, che non è sempre intercambiabile con $U_b$;
- $S_{\mathrm{eff}}$ è l’area sottoposta ad almeno il $90\%$ del campo massimo;
- $R_a$ è la rugosità aritmetica della superficie, in $\mu\mathrm m$.

Per un campo ideale perfettamente uniforme si ha $E_b\simeq U_b/s$. Negli schermi, però, il campo è non uniforme: il valore locale $E_{\max}$ non coincide con $U_b/s$. Si può descrivere la geometria mediante un fattore di utilizzazione del campo

$$
\beta_g=\frac{E_{\max}}{U_b/s},
$$

da cui $E_{\max}=\beta_g U_b/s$. Per questo motivo un’area efficace più grande può ridurre la tensione di breakdown anche quando la distribuzione del campo diventa più uniforme.

**Distinguiamo inoltre due legge che vengono spesso confuse:**

- legge di potenza: $y=kx^N$, retta in scala $\log$–$\log$;
- esponenziale: $y=ae^{bx}$, retta quando $\ln y$ viene riportato contro $x$ in scala semilogaritmica.

Le curve principali di questo articolo sono soprattutto **potenze**, non esponenziali e non polinomi.

## 2. Figure 1–3: non sono grafici di una funzione

Sono disegni geometrici. Non ha senso attribuire loro un’espressione $y=f(x)$.

Nella Figura 3, per un elettrodo coplanare circolare di diametro $d_e$, l’area della faccia è

$$
S=\frac{\pi d_e^2}{4}.
$$

Se $d_e$ è numericamente in millimetri e $S$ deve essere espresso in centimetri quadrati,

$$
S_{\mathrm{cm^2}}=\frac{\pi}{400}\,d_{e,\mathrm{mm}}^2 .
$$

Per $d_e=30,40,50,80,100\ \mathrm{mm}$ si ottengono, arrotondando, $7{,}07$, $12{,}57$, $19{,}63$, $50{,}27$ e $78{,}54\ \mathrm{cm^2}$: è esattamente la Tabella 1.

La figura degli schermi mostra invece perché la geometria non può essere descritta soltanto dal gap: contano anche i raggi degli anelli, la disposizione degli elettrodi e le zone di concentrazione del campo.

## 3. Figure 4–6: mappe del campo e profilo lungo il bordo

### Figure 4 e 6

Sono mappe spaziali, non semplici curve. Le aree scure rappresentano maggiore intensità di campo. La concentrazione è massima vicino al bordo coplanare o alla zona critica dell’anello dello schermo. Lontano da queste zone il campo cambia più lentamente.

Per una geometria lineare in vuoto, il campo si calcola da

$$
\nabla^2\varphi=0,\qquad \mathbf E=-\nabla\varphi .
$$

A geometria fissa vale la proprietà di scaling

$$
\mathbf E(U,\mathbf x)=U\,\mathbf E(U=1\ \mathrm V,\mathbf x).
$$

Quindi raddoppiare $U$ raddoppia il campo in ogni punto, ma non cambia la distribuzione normalizzata $E/E_{\max}$.

### Figura 5

Il campo vale circa $10\ \mathrm{kV/mm}$ nella zona centrale: è coerente con $U/s=100\ \mathrm{kV}/10\ \mathrm{mm}=10\ \mathrm{kV/mm}$. Presso il bordo sale fino a circa $11\ \mathrm{kV/mm}$ e poi scende rapidamente. Il fattore di concentrazione al bordo è dunque approssimativamente

$$
\beta_g\simeq\frac{11}{10}=1{,}1 .
$$

Un’approssimazione regolare, ricavata soltanto per riprodurre la forma visibile, è

$$
\widehat E(x)\simeq
\begin{cases}
10, & x\leq 45,\\[2mm]
10-\dfrac{(x-45)^3}{4}+\dfrac{3(x-45)^2}{4},
&45<x<47,\\[2mm]
8+3\cos\!\left[\dfrac{\pi(x-47)}6\right],
&47\leq x\leq53 ,
\end{cases}
$$

dove $\widehat E$ è in $\mathrm{kV/mm}$ e $x$ è una coordinata lungo il percorso, in millimetri. È una funzione **a tratti**: costante, polinomiale cubica e poi cosenoidale. Non è una legge fisica generale.

Con $E_{\max}\simeq11$, la soglia del $90\%$ è $0{,}9E_{\max}\simeq9{,}9\ \mathrm{kV/mm}$. Sulla parte discendente la funzione approssimata attraversa questa soglia a circa $x\simeq48{,}7\ \mathrm{mm}$. Questo punto aiuta a capire che cosa intenda l’autore per area interessata da almeno il $90\%$ del campo massimo. La superficie efficace completa, tuttavia, si ottiene integrando l’estensione bidimensionale della regione, non semplicemente moltiplicando una lunghezza per una larghezza arbitraria.

## 4. Figura 7: curve sperimentali/simulate che si possono approssimare con gaussiane

Ogni curva rappresenta il campo lungo la superficie dell’anello inferiore. A $s$ maggiore il massimo è più basso e il profilo tende a diventare più distribuito.

Tre approssimazioni gaussiane che riproducono bene le caratteristiche salienti sono:

$$
\widehat E_5(x)\simeq6+16{,}5
 \exp\!\left[-\left(\frac{x-8}{6{,}5}\right)^2\right],
$$

$$
\widehat E_{10}(x)\simeq5{,}5+8{,}5
 \exp\!\left[-\left(\frac{x-6}{7}\right)^2\right],
$$

$$
\widehat E_{20}(x)\simeq5+4{,}2
 \exp\!\left[-\left(\frac{x-5{,}5}{8}\right)^2\right],
$$

con $x$ in millimetri ed $E$ in $\mathrm{kV/mm}$. I massimi risultano rispettivamente circa $22{,}5$, $14$ e $9{,}2\ \mathrm{kV/mm}$.

Una forma generale è

$$
E(x)\simeq B+A\exp[-(x-x_0)^2/w^2],
$$

dove:

- $B$ è il livello di fondo lontano dal picco;
- $A$ controlla la prominenza del picco;
- $x_0$ ne dà la posizione;
- $w$ controlla la larghezza.

Per questa funzione, l’intervallo in cui $E\geq0{,}9E_{\max}$, con $E_{\max}=B+A$, è

$$
x_0-h\leq x\leq x_0+h,\qquad
h=w\sqrt{-\ln\!\left(\frac{0{,}9(B+A)-B}{A}\right)} .
$$

Lunghezza dell’intervallo: $L_{90}=2h$. Applicando la formula ai tre modelli si ottengono, in maniera indicativa, $L_{90}\simeq5{,}0$, $5{,}9$ e $8{,}0\ \mathrm{mm}$. $L_{90}$ è una **lunghezza lungo il profilo**, non direttamente $S_{\mathrm{eff}}$ in $\mathrm{cm^2}$, ma mostra perché la regione più sollecitata si estenda con il gap.

## 5. Figura 8: il compromesso fra campo massimo e area efficace

Il grafico mette in relazione due grandezze che non variano nello stesso verso:

1. aumentando il gap o il raggio di arrotondamento, il campo massimo diminuisce;
2. lo stesso intervento può aumentare l’area efficace;
3. un campo massimo minore favorisce la tenuta, mentre un’area efficace maggiore aumenta la probabilità statistica di trovare una criticità superficiale.

Non esiste quindi una singola curva universale $y(x)$. Una rappresentazione locale della tendenza, a parametro geometrico fissato, può essere

$$
\frac{E_{\max}(s)}{E_{\max}(s_0)}
 \simeq\left(\frac{s}{s_0}\right)^{-\beta},\qquad \beta>0,
$$

e, separatamente,

$$
\frac{S_{\mathrm{eff}}(s)}{S_{\mathrm{eff}}(s_0)}
 \simeq\left(\frac{s}{s_0}\right)^{\gamma},\qquad \gamma>0 .
$$

$\beta$ e $\gamma$ sono coefficienti da stimare sui dati della singola curva. La Figura 8 ricostruita usa valori soltanto grafici; il testo non consente di attribuire loro coefficienti sperimentali certi.

## 6. Figure 9 e 10: non vanno interpolate come curve fisiche

### Figura 9

L’ascissa rappresenta l’ordine temporale delle prove e l’ordinata la tensione registrata. L’andamento frastagliato deriva dalla procedura di misura e dalla dispersione statistica dei breakdown. Non è il profilo di un campo né la risposta deterministica di un sistema.

Per i dati illustrativi incorporati nel codice si ha

$$
\bar U_b=\frac1{10}\sum_{n=1}^{10}U_n=165\ \mathrm{kV},
$$

con valori compresi fra $145$ e $180\ \mathrm{kV}$. Un modello statistico appropriato è

$$
U_n=\bar U_b+\varepsilon_n,
$$

con $\varepsilon_n$ scarto casuale rispetto alla media. Un polinomio ad alto grado passante per tutti i punti ricostruirebbe anche il rumore e non predirebbe bene la prova successiva.

### Figura 10

È un diagramma di procedura. Se $U_0$ è il livello iniziale e $\Delta U$ l’incremento, pari a $5$–$10\ \mathrm{kV}$ secondo il testo, i livelli sono

$$
U_j=U_0+j\Delta U,\qquad j=0,1,2,\ldots
$$

Ogni livello viene verificato con tre *hold values*. Se il livello $k_{\max}$ è l’ultimo con tre verifiche positive, il limite di resistenza risultante è

$$
U_{\mathrm{lim}}\simeq U_0+k_{\max}\Delta U .
$$

Il punto di breakdown successivo non va mediato con il limite appena trovato senza definire una procedura statistica diversa.

## 7. Figura 11: famiglia di leggi di potenza

La legge originale è $U_b(s)=f s^\alpha$. Le singole curve non hanno la stessa $f$, perché cambia l’area efficace.

Posso derivare un modello numerico combinato, **assumendo** che le due relazioni empiriche dell’articolo possano essere combinate in forma moltiplicativa. Non è un ulteriore risultato sperimentale degli autori.

Pongo $A=S_{\mathrm{eff}}/(1\ \mathrm{cm^2})$ e $\sigma=s/(1\ \mathrm{mm})$. Per $R_a=0{,}6\ \mu\mathrm m$ il modello usato nei grafici è

$$
\widehat U_b(\mathrm{kV})
 \simeq152{,}8\,A^{-0{,}16}\sigma^{0{,}35}.
$$

Equivale a $U_b=f(S)s^{0{,}35}$ con

$$
f(S)\simeq152{,}8\left[\frac{S}{1\ \mathrm{cm^2}}\right]^{-0{,}16}
 \mathrm{kV/mm^{0{,}35}} .
$$

Alcuni valori risultanti sono:

| $S_{\mathrm{eff}}$ ($\mathrm{cm^2}$) | $f$ nel modello, con $s$ in mm | $\widehat U_b$ a $s=10$ mm |
|---:|---:|---:|
| 7,07 | 111,7 | circa 250 kV |
| 12,57 | 101,9 | circa 228 kV |
| 19,63 | 94,9 | circa 212 kV |
| 50,27 | 81,6 | circa 183 kV |
| 78,54 | 76,0 | circa 170 kV |

A parità di $s$, una $S_{\mathrm{eff}}$ maggiore abbassa $U_b$: è l’effetto area. A parità di $S_{\mathrm{eff}}$, la dipendenza da $s^{0{,}35}$ fa aumentare $U_b$ con il gap, ma in modo meno che proporzionale. In scala logaritmica-logaritmica le curve approssimate sono rette di coefficiente angolare $0{,}35$.

## 8. Figura 12: tensione di tenuta e resistenza dielettrica non vanno confuse

Per gli schermi una forma coerente con la discussione è

$$
\widehat U_{b,r}(s)=f_r s^{\alpha_r},\qquad
0<\alpha_r<1 ,
$$

se le curve rappresentano una tensione di tenuta che cresce con il gap ma si appiattisce. I parametri dipendono dal raggio $r$.

Il comportamento qualitativo è:

- la curva per $r=5\ \mathrm{mm}$ dà prestazioni superiori a quella per $r=2\ \mathrm{mm}$;
- la curva per $r=8\ \mathrm{mm}$ è prossima a quella per $5\ \mathrm{mm}$ e non mostra un ulteriore miglioramento rilevante.

La cosiddetta diminuzione di “dielectric strength” con il gap può riguardare il campo macroscopico medio, non necessariamente la tensione. Se $U_b\propto s^\alpha$ con $0<\alpha<1$, allora

$$
\frac{U_b}{s}\propto s^{\alpha-1},
$$

e quindi il campo medio $U_b/s$ diminuisce. Questo non contraddice l’aumento della tensione di tenuta.

I coefficienti $f_r$ e $\alpha_r$ non possono essere ricavati onestamente con cifre certe soltanto dalla frase OCR. Per derivarli da due punti letti sulla stessa curva,

$$
\alpha_r=\frac{\ln(U_2/U_1)}{\ln(s_2/s_1)},\qquad
f_r=U_1s_1^{-\alpha_r}.
$$

Più di due punti andrebbero invece utilizzati in regressione. Il codice della Figura 12 usa quindi curve soltanto dimostrative e non attribuisce quei coefficienti agli autori.

## 9. Figura 13: le funzioni sono esplicite e non servono approssimazioni inventate

Confrontando le equazioni (2)–(4), si trova $\zeta(s)\simeq-0{,}15$. Si può quindi scrivere una legge adimensionale, che esplicita le unità:

$$
\widehat U_b(R_a,s)
 \simeq72{,}6
 \left(\frac{s}{1\ \mathrm{mm}}\right)^{0{,}35}
 \left(\frac{R_a}{1\ \mu\mathrm m}\right)^{-0{,}15}
 \ \mathrm{kV}.
$$

Per singoli valori del gap:

$$
\begin{aligned}
U_b(R_a,5\ \mathrm{mm})&\simeq127{,}5\,R_{a,\mu\mathrm m}^{-0{,}15}\ \mathrm{kV},\\
U_b(R_a,10\ \mathrm{mm})&\simeq162{,}4\,R_{a,\mu\mathrm m}^{-0{,}15}\ \mathrm{kV},\\
U_b(R_a,15\ \mathrm{mm})&\simeq187{,}3\,R_{a,\mu\mathrm m}^{-0{,}15}\ \mathrm{kV},\\
U_b(R_a,20\ \mathrm{mm})&\simeq207{,}1\,R_{a,\mu\mathrm m}^{-0{,}15}\ \mathrm{kV}.
\end{aligned}
$$

L’esponente della rugosità è sempre approssimativamente $-0{,}15$: cambiando $s$ cambia principalmente la posizione verticale della curva. Questo significa che la pendenza relativa

$$
\frac{\mathrm d\ln U_b}{\mathrm d\ln R_a}\simeq-0{,}15
$$

è quasi indipendente dal gap.

Per esempio, aumentando $R_a$ da $0{,}1$ a $0{,}6\ \mu\mathrm m$, il modello prevede una riduzione di $U_b$ di circa il $23{,}5\%$. Le curve non sono esponenziali $e^{-kR_a}$: sono **potenze di $R_a$ con esponente negativo**.

## 10. Figura 14: curva numerica derivata da $K$ e $N$

La costante $K=34{,}2\ \mathrm{kV/mm}$ indica che qui si sta regredendo un campo, non direttamente una tensione. Il valore $N=0{,}16$ va interpretato attraverso l’esponente negativo fisicamente coerente con la diminuzione della tenuta all’aumentare dell’area. Si ricava quindi

$$
\widehat E_b(S)
 \simeq34{,}2\left(\frac{S}{1\ \mathrm{cm^2}}\right)^{-0{,}16}
 \ \mathrm{kV/mm}.
$$

In forma esponenziale equivalente, ma non esponenziale nella variabile $S$,

$$
\widehat E_b(S)=34{,}2
 \exp\!\left[-0{,}16\ln\!\left(\frac{S}{1\ \mathrm{cm^2}}\right)\right].
$$

Valori ottenuti sul modello:

| $S$ ($\mathrm{cm^2}$) | $\widehat E_b$ ($\mathrm{kV/mm}$) |
|---:|---:|
| 7,07 | circa 25,0 |
| 12,57 | circa 22,8 |
| 19,63 | circa 21,2 |
| 50,27 | circa 18,3 |
| 78,54 | circa 17,0 |

Poiché $S\propto d_e^2$, in funzione del diametro l’esponente raddoppia in valore assoluto. Scrivendo $d$ numericamente in millimetri,

$$
\widehat E_b(d)\simeq74{,}3\,d^{-0{,}32}\ \mathrm{kV/mm}.
$$

Per l’elettrodo da $100\ \mathrm{mm}$ si ottiene circa $17\ \mathrm{kV/mm}$. Con gap $10\ \mathrm{mm}$ e interpretando questo come campo medio di breakdown, $U_b\simeq170\ \mathrm{kV}$, molto vicino ai $165\ \mathrm{kV}$ della serie esemplificativa. La differenza ricorda che siamo usando un modello medio e non lo specifico insieme di valori misurati.

## 11. Figura 15: la curva numerica è quella di Okawa, non quella inventata per gli schermi

La curva di confronto è l’equazione (6):

$$
E_b=580\frac{\mathrm{kV}}{\mathrm{cm}}
 \left(\frac{S_{\mathrm{eff}}}{1\ \mathrm{cm^2}}\right)^{-0{,}25}.
$$

Poiché $580\ \mathrm{kV/cm}=58\ \mathrm{kV/mm}$, in unità più comode per confrontarla con la Figura 14:

$$
\widehat E_{\mathrm{Okawa}}
 =58\left(\frac{S}{1\ \mathrm{cm^2}}\right)^{-0{,}25}
 \ \mathrm{kV/mm}.
$$

Esempi:

- $S=10\ \mathrm{cm^2}$: circa $32{,}6\ \mathrm{kV/mm}$;
- $S=100\ \mathrm{cm^2}$: circa $18{,}3\ \mathrm{kV/mm}$;
- $S=1000\ \mathrm{cm^2}$: circa $10{,}3\ \mathrm{kV/mm}$.

La banda grigia nel grafico ricostruito serve soltanto a visualizzare l’affermazione degli autori secondo cui i valori degli schermi risultano più alti: **non è un insieme di dati digitalizzati**.

Per una famiglia empirica degli schermi si userebbe normalmente

$$
\widehat E_{b,\mathrm{sch}}=k_{\mathrm{sch}}S^{N_{\mathrm{sch}}},
$$

con $k_{\mathrm{sch}}$ e $N_{\mathrm{sch}}$ specifici per geometria e finitura. Il miglioramento elettrolucidatura spiega fisicamente perché questi valori possano superare la curva di Okawa: meno microrilevi e migliore condizione superficiale tendono a ridurre le iniziazioni di breakdown. Non è però lecito ricavare dal testo una nuova coppia numerica $(k_{\mathrm{sch}},N_{\mathrm{sch}})$ e presentarla come originale.

## 12. Come derivare coefficienti da una vera digitalizzazione

Se si digitalizzano i punti $(x_i,y_i)$ del grafico originale, la scelta della funzione si fa osservando le trasformazioni:

1. **$y$ contro $x$:** valutare retta o curva e differenza sistematica dai residui.
2. **$\ln y$ contro $\ln x$:** se i punti sono allineati, usare una legge di potenza.
3. **$\ln y$ contro $x$:** se i punti sono allineati, usare un esponenziale.
4. Usare un polinomio soltanto come interpolazione locale, non come legge fisica automatica.

Codice autonomo per il fitting:

```python
import numpy as np

def fit_potenza(x, y):
    x = np.asarray(x, dtype=float)
    y = np.asarray(y, dtype=float)
    n, logk = np.polyfit(np.log(x), np.log(y), 1)  # y = k*x**n
    k = np.exp(logk)
    yfit = k * x**n
    r2 = 1 - np.sum((y-yfit)**2) / np.sum((y-y.mean())**2)
    return k, n, r2

def fit_esponenziale(x, y):
    x = np.asarray(x, dtype=float)
    y = np.asarray(y, dtype=float)
    b, loga = np.polyfit(x, np.log(y), 1)  # y = a*exp(b*x)
    a = np.exp(loga)
    yfit = a * np.exp(b*x)
    r2 = 1 - np.sum((y-yfit)**2) / np.sum((y-y.mean())**2)
    return a, b, r2
```

In `fit_potenza`, un risultato $n<0$ indica una diminuzione all’aumentare di $x$. Per $E_b(S)$ il modello corrispondente è $E_b=kS^{n}$, con $k>0$.

**Limite fondamentale:** una funzione approssimata è valida soltanto nell’intervallo e nelle condizioni in cui è stata ottenuta. Le equazioni dell’articolo non vanno extrapolate a materiali diversi, altre forme geometriche, altre sequenze di condizionamento o tensioni nominali molto lontane dai valori sperimentali.
