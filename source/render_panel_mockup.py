import json,sys, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt, matplotlib.patches as pa
p=json.load(open(sys.argv[1]))['patcher']
fig,ax=plt.subplots(figsize=(21,3.5)); ax.set_xlim(0,1064); ax.set_ylim(169,0); ax.set_aspect('equal'); ax.axis('off')
for b in p['boxes']:
    b=b['box']; r=b.get('presentation_rect'); mc=b['maxclass']
    if not r or mc=='ubutton': continue
    if mc=='panel': ax.add_patch(pa.FancyBboxPatch(r[:2],r[2],r[3],boxstyle='round,pad=0,rounding_size=%s'%b.get('rounded',0),color=b['bgcolor'][:3],lw=0)); continue
    if mc=='comment':
        ax.text(r[0]+1,r[1]+r[3]*0.75,b['text'],color=b['textcolor'][:3],fontsize=b['fontsize']*0.95,weight='bold' if b.get('fontface') else 'normal'); continue
    v=b.get('saved_attribute_attributes',{}).get('valueof',{})
    if mc=='live.dial':
        import matplotlib.patches as P
        cx,cy,rad=r[0]+r[2]/2,r[1]+r[3]*0.55,min(r[2],r[3])*0.27
        ax.add_patch(P.Arc((cx,cy),2*rad,2*rad,theta1=-60,theta2=240,color=b['dialcolor'][:3],lw=3))
        ax.add_patch(P.Arc((cx,cy),2*rad,2*rad,theta1=110,theta2=240,color=b['activedialcolor'][:3],lw=3))
        ax.text(cx,r[1]+8,v['parameter_shortname'],color=b['textcolor'][:3],fontsize=6.3,ha='center')
    elif mc=='live.meter~':
        ax.add_patch(pa.Rectangle(r[:2],r[2]*0.6,r[3],color=b['coldcolor'][:3])); ax.add_patch(pa.Rectangle((r[0]+r[2]*0.6,r[1]),r[2]*0.25,r[3],color=b['warmcolor'][:3]))
    elif mc=='live.text':
        on=v['parameter_initial'][0]==1
        ax.add_patch(pa.Rectangle(r[:2],r[2],r[3],fc=(b['bgoncolor'] if on else b['bgcolor'])[:3],ec=b['bordercolor'][:3],lw=1))
        ax.text(r[0]+r[2]/2,r[1]+r[3]*0.65,b['text'],color=b['textcolor'][:3],fontsize=6.5,ha='center',weight='bold')
    else:
        items=v['parameter_enum']; ini=int(v['parameter_initial'][0])
        if mc=='live.menu':
            ax.add_patch(pa.Rectangle(r[:2],r[2],r[3],fc=b['bgcolor'][:3],ec=b['bordercolor'][:3],lw=0.7))
            ax.text(r[0]+3,r[1]+r[3]*0.72,items[ini]+'  ▾',color=b['textcolor'][:3],fontsize=6.3)
        else:
            n=len(items); vert=b.get('num_lines_presentation',0)==n
            for k,t in enumerate(items):
                if vert: rr=(r[0],r[1]+k*r[3]/n,r[2],r[3]/n)
                else: rr=(r[0]+k*r[2]/n,r[1],r[2]/n,r[3])
                sel=k==ini
                ax.add_patch(pa.Rectangle(rr[:2],rr[2],rr[3],fc=(b['bgoncolor'] if sel else b['bgcolor'])[:3],ec=b['bordercolor'][:3],lw=0.7))
                ax.text(rr[0]+rr[2]/2,rr[1]+rr[3]*0.72,t,color=(b['textoncolor'] if sel else b['textcolor'])[:3],fontsize=5.8,ha='center')
plt.savefig(sys.argv[2],dpi=110,bbox_inches='tight',facecolor='k')
