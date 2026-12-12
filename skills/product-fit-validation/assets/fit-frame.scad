// 四边试装框。单位 mm，向量顺序为高、宽、深。示例值不代表实测规格。
// 将本文件复制到项目，改好参数后按 F5 预览、F6 渲染。打印件背面贴板。
cavity = [101, 71, 4.6]; // 内腔净尺寸，含预留间隙
part = [0, 0, 0];       // 封袋后的外形，填三项正数预览，全部为零时隐藏
wall = 3.6;             // 侧壁
base = 1.6;             // 背板
radius = 3.2;           // 外圆角半径
relief = 1.0;           // 四角向外多留的空间
bevel = 0.6;            // 正面入口导角
dots = 0;               // 识别点，深 0.4 mm，可区分同盘试件

/* [Hidden] */
$fn = 40;
eps = 0.02;
h = cavity[0];
w = cavity[1];
d = cavity[2];
half = w/2;
z = base+d;
assert(len(cavity)==3 && h>40 && w>40 && d>bevel && base>0);
assert(radius>0 && radius<=wall && relief>=0 && bevel>0);
assert(wall-max(bevel,relief)>=2 && bevel<2);
assert(dots>=0 && dots<=3 && floor(dots)==dots && (dots==0 || z>0.4));
assert(len(part)==3 && (min(part)>0 || part==[0,0,0]));

module rounded(width, height, r) {
    offset(r=r) square([width-2*r, height-2*r], center=true);
}

module opening() {
    // 保留中央直边作测量基准，袋角分别向相邻两侧避让。
    edge = [[-half,6],[-half-relief,4],[-half-relief,-relief],
            [-half+4,-relief],[-half+6,0],[half-6,0],
            [half-4,-relief],[half+relief,-relief],[half+relief,4],[half,6]];
    upper = [for(i=[len(edge)-1:-1:0]) [edge[i][0],h-edge[i][1]]];
    translate([0,-h/2,base]) linear_extrude(d+eps)
        offset(r=0.35) offset(delta=-0.35) polygon(concat(edge,upper));
}

module lead_in(length, distance) {
    translate([distance,0,z]) rotate([90,0,0])
        linear_extrude(length,center=true)
            polygon([[-eps,-bevel-eps],[bevel+eps,eps],[-eps,eps]]);
}

difference() {
    linear_extrude(z) rounded(w+2*wall,h+2*wall,radius);
    opening();
    for (angle=[0,180]) rotate([0,0,angle]) {
        lead_in(h,half);
        rotate([0,0,90]) lead_in(w,h/2);
    }
    // 背面留三个推取窗口，两条齐平支承筋。上端留托面检查折口。
    span = (w-18)/3;
    for (i=[-1,0,1]) translate([i*(span+4),-4,-eps])
        linear_extrude(base+2*eps) rounded(span,h-30,3.5);
    if (dots>0) for (i=[0:dots-1])
        translate([(i-(dots-1)/2)*4,-(h+wall+bevel)/2,z-0.4])
            cylinder(r=0.8,h=0.4+eps);
}

if (min(part)>0) {
    echo("总间隙 [高,宽,深] mm", cavity-part);
    if (min(cavity-part)<0) echo("存在负间隙，核对占位尺寸后再试装");
    // 外形底端朝负 Y，背面贴托面。占位仅在预览显示，渲染与导出排除。
    %translate([-part[1]/2,-h/2,base]) cube([part[1],part[0],part[2]]);
}
