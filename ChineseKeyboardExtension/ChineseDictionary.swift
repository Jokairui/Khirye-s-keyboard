//
//  ChineseDictionary.swift
//  ChineseKeyboardExtension
//
//  Dictionary for pinyin to Chinese character mapping
//

import Foundation

class ChineseDictionary {

    static let shared = ChineseDictionary()

    private var pinyinMap: [String: [String]] = [:]

    private init() {
        loadDictionary()
    }

    private func loadDictionary() {
        // Basic pinyin to Chinese character mapping
        // This is a simplified dictionary. In production, you would load from a comprehensive database.
        pinyinMap = [
            // Common single characters
            "ni": ["你", "尼", "泥", "妮"],
            "hao": ["好", "号", "毫", "豪"],
            "wo": ["我", "握", "沃"],
            "de": ["的", "得", "德"],
            "shi": ["是", "十", "时", "事", "世", "室"],
            "zhe": ["这", "着", "者"],
            "ge": ["个", "各", "格"],
            "ta": ["他", "她", "它", "塔"],
            "men": ["们", "门", "闷"],
            "bu": ["不", "部", "步"],
            "zai": ["在", "再", "载"],
            "you": ["有", "又", "右", "友"],
            "yi": ["一", "已", "以", "意", "义"],
            "dao": ["到", "道", "倒"],
            "le": ["了", "乐"],
            "ma": ["吗", "妈", "马", "麻"],
            "shang": ["上", "商", "伤"],
            "xia": ["下", "夏", "吓"],
            "lai": ["来", "莱"],
            "qu": ["去", "取", "趣"],
            "hui": ["会", "回", "汇"],
            "neng": ["能"],
            "yao": ["要", "药", "腰"],
            "shuo": ["说", "硕"],
            "dui": ["对", "队"],
            "ba": ["把", "吧", "爸"],
            "gei": ["给"],
            "rang": ["让", "嚷"],
            "kan": ["看", "刊"],
            "jian": ["见", "间", "建"],
            "tian": ["天", "田", "甜"],
            "di": ["地", "第", "底"],
            "ren": ["人", "认", "任"],
            "sheng": ["生", "声", "升"],
            "ming": ["名", "明", "命"],
            "jia": ["家", "加", "价"],
            "guo": ["国", "过", "果"],
            "xue": ["学", "雪", "血"],
            "xiao": ["小", "笑", "校"],
            "da": ["大", "达", "答"],
            "dian": ["点", "店", "电"],
            "jin": ["进", "今", "金"],
            "chu": ["出", "初", "处"],
            "li": ["里", "理", "李"],
            "bei": ["被", "北", "背"],
            "tong": ["同", "通", "童"],
            "gong": ["公", "工", "共"],
            "si": ["四", "思", "司"],
            "dong": ["东", "动", "懂"],
            "xi": ["西", "习", "喜"],
            "nan": ["南", "男", "难"],
            "cheng": ["成", "城", "程"],
            "zhong": ["中", "种", "重"],
            "xin": ["新", "心", "信"],
            "kai": ["开", "凯"],
            "guan": ["关", "观", "管"],
            "zuo": ["做", "作", "坐"],
            "xiang": ["想", "向", "相"],
            "yong": ["用", "永", "勇"],
            "wen": ["问", "文", "闻"],
            "shou": ["手", "收", "首"],
            "mei": ["每", "美", "没"],
            "zhi": ["知", "之", "只", "支"],
            "jiu": ["就", "旧", "九"],
            "yin": ["因", "音", "银"],
            "wei": ["为", "位", "未", "味"],
            "suo": ["所", "索"],
            "er": ["而", "儿", "二"],
            "cong": ["从", "聪"],
            "dan": ["但", "单", "蛋"],
            "ran": ["然", "燃"],
            "hou": ["后", "候", "厚"],
            "qian": ["前", "钱", "千"],
            "nei": ["内"],
            "wai": ["外"],
            "zuo": ["左", "做", "作"],
            "you": ["右", "有", "又"],
            "ben": ["本", "奔"],
            "shi": ["事", "是", "十", "时"],
            "qing": ["请", "情", "清"],
            "ke": ["可", "科", "课"],

            // Common words - two characters
            "nihao": ["你好"],
            "xie": ["谢", "写", "些"],
            "xin": ["新", "心", "信"],
            "shijie": ["世界"],
            "pengyou": ["朋友"],
            "zhongguo": ["中国"],
            "beijing": ["北京"],
            "shanghai": ["上海"],
            "daxue": ["大学"],
            "laoshi": ["老师"],
            "xuesheng": ["学生"],
            "gongzuo": ["工作"],
            "shijian": ["时间"],
            "xianzai": ["现在"],
            "mingtian": ["明天"],
            "zuotian": ["昨天"],
            "jintian": ["今天"],
            "shangwu": ["上午"],
            "xiawu": ["下午"],
            "wanshang": ["晚上"],
            "zaoshang": ["早上"],
            "xingqi": ["星期"],
            "yueliang": ["月亮"],
            "taiyang": ["太阳"],
            "xingxing": ["星星"],
            "shuiguo": ["水果"],
            "canjia": ["参加"],
            "huodong": ["活动"],
            "youxi": ["游戏"],
            "dianying": ["电影"],
            "yinyue": ["音乐"],
            "shuji": ["书籍"],
            "baozhi": ["报纸"],
            "zazhi": ["杂志"],
            "shouji": ["手机"],
            "diannao": ["电脑"],
            "wangluo": ["网络"],
            "hulianwang": ["互联网"],
            "keji": ["科技"],
            "yiliao": ["医疗"],
            "jiankang": ["健康"],
            "yundong": ["运动"],
            "lvxing": ["旅行"],
            "chifan": ["吃饭"],
            "heshui": ["喝水"],
            "shuijiao": ["睡觉"],
            "qichuang": ["起床"],
            "xizao": ["洗澡"],
            "dushu": ["读书"],
            "xuexi": ["学习"],
            "gongsi": ["公司"],
            "yiyuan": ["医院"],
            "xuexiao": ["学校"],
            "shangdian": ["商店"],
            "fandian": ["饭店"],
            "jiudian": ["酒店"],
            "jichang": ["机场"],
            "huochezhan": ["火车站"],
            "gongyuan": ["公园"],
            "tushuguan": ["图书馆"],
            "bowuguan": ["博物馆"],
            "yinhang": ["银行"],
            "youju": ["邮局"],
            "chaoshi": ["超市"],
        ]
    }

    func lookup(pinyin: String) -> [String] {
        return pinyinMap[pinyin] ?? []
    }

    func prefixLookup(pinyin: String) -> [String] {
        var results: [String] = []

        for (key, values) in pinyinMap {
            if key.hasPrefix(pinyin) {
                results.append(contentsOf: values)
                if results.count >= 10 {
                    break
                }
            }
        }

        return results
    }

    func addWord(pinyin: String, characters: String) {
        if var existing = pinyinMap[pinyin] {
            if !existing.contains(characters) {
                existing.insert(characters, at: 0)
                pinyinMap[pinyin] = existing
            }
        } else {
            pinyinMap[pinyin] = [characters]
        }
    }
}
