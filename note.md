# Godot教程需记注意事项
## 项目设置
1. 像素游戏需要在项目设置》渲染》纹理》过滤模式》Nearest
2. 输入设置中可以映射按键

## GDScript API
1. _ready() 函数在节点第一次被加载时调用，用于初始化节点。
2. _process() 函数在每个帧被渲染前调用，用于处理输入和更新游戏逻辑，间隔时间不固定。
3. _physics_process() 函数在每个物理帧被渲染前调用，间隔时间是固定的，默认是 1/60 秒，用于处理物理逻辑。物理碰撞应使用这个函数。
4. 可以用

        await get_tree().create_timer(3).timeout

    进行异步时延
5. 可以用

        get_tree().reload_current_scene()

    来重置当前场景
6. timer有onshot和autostart属性
7. 可以用

        @export var bullet_scene: PackedScene
    
    来导入场景到这个脚本
8. 用

        get_tree().current_scene.add_child(bullet_node)
    
    来添加子弹节点到当前场景中
9. or是GDScript中和||类似的逻辑运算符。and是GDScript中和&&类似的逻辑运算符。
10.         spawn_timer.wait_time = clamp(spawn_timer.wait_time, 1, 3)

    clamp函数可以用来限制一个值在一个范围内。
11.         slime_node.position = Vector2(260, randf_range(-120, 120))

    randf_range函数可以用来生成一个在指定范围内的随机浮点数。



## 游戏开发Tips
1. 可以用CharacterBody2D节点来制作游戏角色。
2. 可以用Sprite2D节点来显示游戏角色的图片。
3. AnimationSprite2D节点可以用来播放动画，可以用脚本决定播放哪个动画。
    - 可以用flip_h和flip_v属性来水平和垂直方向的翻转
4. 可以用CollisionShape2D节点来定义游戏角色的碰撞形状。
    - 可以用其中的WallBoundaryShape2D类型来制作空气墙
        - WallBoundary的箭头方向是空气，背后是碰撞实体
5. 玩家应该有CollisionShape2D节点来定义玩家的碰撞形状，不然不会被空气墙阻挡
6. 场景节点中越靠下的子节点越先被渲染
7. 要经常用signal来处理事件，会更方便
8. 可以用alt键加鼠标左键来以原点为中心地调整rect形状的碰撞体积
    - 可以点击碰撞形状来精确修改碰撞体积
9. 可以把节点拖进代码来获取节点
10. 可以用分组来识别节点，特别是在应对敌对的节点时，比如打过来的子弹
