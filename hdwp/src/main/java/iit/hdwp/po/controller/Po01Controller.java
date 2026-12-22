package iit.hdwp.po.controller;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.po.service.Po01Service;
import iit.hdwp.po.vo.Po01VO;
import iit.hdwp.po.vo.Po01HistVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Po01Controller {
	@Autowired
	private Po01Service po01Service;

	/**
	 * 양식장 조회 화면
	 * @return "/po/po0101M"
	 * @exception Exception
	 */
    @RequestMapping(value="po/po0101M.hdwp")
    public String selectFarmFishList() throws Exception {
        return "/po/po0101M";

    }

    /**
	 * 양식장 현황 조회 화면
	 * @return "/po/po0101T"
	 * @exception Exception
	 */
    @RequestMapping(value="po/po0101T.hdwp")
    public String selectFarmStatistic() throws Exception {
        return "/po/po0101T";

    }

    /**
   	 * 양식장 등록/상세보기 화면
   	 * @return "/po/po0101I"
   	 * @exception Exception
   	 */
       @RequestMapping(value="po/po0101I.hdwp")
       public String saveFarmFish(HttpServletRequest request,Model model, Po01VO po01VO) throws Exception {
    	   boolean auth = false;
    	   String farmFishCd = null;
    	   if(po01VO.getFarmFishCd() == null){
	    		auth = true;
	    	}else{
	    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
	    		if(po01VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())
	    				){
	    			auth = true;
	    		}
	    		farmFishCd = po01VO.getFarmFishCd();
	    	}
	       model.addAttribute("auth", auth);
    	   model.addAttribute("farmFishCd", farmFishCd);
    	   model.addAttribute("viewMode", po01VO.getViewMode());
           return "/po/po0101I";

       }

    /**
	 * 양식장 조회
	 *
	 * @param Po01VO
	 * @return List<Po01VO>
	 * @throws Exception
	 * @retrun List<Po01VO>
	*/
	@RequestMapping("po/selectFarmFishList.hdwp")
	@ResponseBody
	public List<Po01VO> selectFarmFishList(HttpServletRequest request, Po01VO Po01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01VO);
		System.out.println(egovMap);
		return po01Service.selectFarmFishList(egovMap);
	}

	/**
	 * 양식장 현황 조회
	 *
	 * @param Po01VO
	 * @return List<Po01VO>
	 * @throws Exception
	 * @retrun List<Po01VO>
	*/
	@RequestMapping("po/selectFarmStatisticList.hdwp")
	@ResponseBody
	public List<Po01VO> selectFarmStatisticList(HttpServletRequest request, Po01VO po01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(po01VO);


		//ApprVO apprVO = (ApprVO) CommonUtil.mapToObject(map, ApprVO.class);
		//List<ApprVO> chkLst = new ArrayList<ApprVO>();

		List<Po01VO> listVo = new ArrayList<Po01VO>();
		List<Po01VO> listVo2 = new ArrayList<Po01VO>();

		listVo = po01Service.selectFarmStatisticList(egovMap);




		for (int i = 0; i < listVo.size(); i++) {
			EgovMap eMap = CommonUtil.voToEgovMap(listVo.get(i));
			Po01VO rtnVo = new Po01VO();

			System.out.println("eMap:"+eMap);
			System.out.println("c:::"+eMap.get("farmFishNm"));

	/*
			 farmFishCd=1.0,
			 farmFishSe=P27001,
			 farmFishArea=P26001,
			 farmFishNm=테스트양식장A,
			 term=시작일:2016-04-20,종료일:2016-04-21,시작일:2016-04-25,
		*/
			rtnVo.setFarmFishCd(eMap.get("farmFishCd").toString());
			rtnVo.setFarmFishSe(eMap.get("farmFishSe").toString());
			rtnVo.setFarmFishArea(eMap.get("farmFishArea").toString());
			rtnVo.setFarmFishNm(eMap.get("farmFishNm").toString());
			rtnVo.setTerm(eMap.get("term").toString());


			//양식장 리스트 색변경
			for (int j = 5; j <= 16; j++) {
				boolean flgMv = false;
				String nm = eMap.get(j).toString();
				String nmv01 = (String) eMap.get(nm);
				String nmv02 = (String) eMap.get(nm);
				String rtnMv01 = "Y";
				String rtnMv02 = "Y";
				System.out.println("m:::"+j+":"+nm+":"+nmv01 +":::"+nmv02);

				if (nmv01 != null) {
					if (nmv01 == "P28001"){ //시작
						rtnMv01 = "Y";
					}else if(nmv01 == "P28002"){

					}

				}else{
					eMap.setValue(j,"N");
				}

				System.out.println("::::::::::::::::::::::::::::::::::::::::::::::::"+j+":"+eMap.get(nm));

			}

			rtnVo.setM01(eMap.get("m01").toString());
			rtnVo.setM02(eMap.get("m02").toString());
			rtnVo.setM03(eMap.get("m03").toString());
			rtnVo.setM04(eMap.get("m04").toString());
			rtnVo.setM05(eMap.get("m05").toString());
			rtnVo.setM06(eMap.get("m06").toString());
			rtnVo.setM07(eMap.get("m07").toString());
			rtnVo.setM08(eMap.get("m08").toString());
			rtnVo.setM09(eMap.get("m09").toString());
			rtnVo.setM10(eMap.get("m10").toString());
			rtnVo.setM11(eMap.get("m11").toString());
			rtnVo.setM12(eMap.get("m12").toString());

			listVo2.add(rtnVo);
		}




		return listVo2;
	}
	public  EgovMap  changeMnVal(EgovMap mapMn) {
		for (int i = 5; i <= 16; i++) {
			String nm = mapMn.get(i).toString();
			String nmv = (String) mapMn.get(nm);

			if (nmv == "Y") {
				mapMn.setValue(i,"N");
			}else if(nmv == "N"){
				mapMn.setValue(i,"Y");
			}
		}
		return mapMn;
	}
	/**
	 * 양식장 이력 조회
	 *
	 * @param Po01HistVO
	 * @return List<Po01HistVO>
	 * @throws Exception
	 * @retrun List<Po01HistVO>
	*/
	@RequestMapping("po/selectFarmFishHistList.hdwp")
	@ResponseBody
	public List<Po01HistVO> selectFarmFishHistList(HttpServletRequest request, Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		System.out.println(egovMap);
		return po01Service.selectFarmFishHistList(egovMap);
	}

	/**
	 * 분석결과
	 *
	 * @param Po01HistVO
	 * @return List<Po01HistVO>
	 * @throws Exception
	 * @retrun List<Po01HistVO>
	*/
	@RequestMapping(value = "po/parmFishResult.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<Po01HistVO> parmFishResult(HttpServletRequest request,@RequestBody Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		System.out.println(egovMap);
		return po01Service.parmFishResult(egovMap);
	}

	
	/**
	 * 양식장 등록
	 *
	 * @param po01VO
	 * @return List<po01VO>
	 * @throws Exception
	 * @retrun List<po01VO>
	 */
	@RequestMapping("po/farmFishSave.hdwp")
	@ResponseBody
	public int farmFishSave(HttpServletRequest request, Po01VO Po01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01VO);
		return po01Service.farmFishSave(egovMap);
	}

	/**
	 * 양식장 사용중지
	 *
	 * @param po01HistVO
	 * @return List<po01HistVO>
	 * @throws Exception
	 * @retrun List<po01HistVO>
	 */
	@RequestMapping("po/updateFarmFishHistStop.hdwp")
	@ResponseBody
	public int updateFarmFishHistStop(HttpServletRequest request, Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		return po01Service.updateFarmFishHistStop(egovMap);
	}

	/**
	 * 양식장 사용시작
	 *
	 * @param po01HistVO
	 * @return List<po01HistVO>
	 * @throws Exception
	 * @retrun List<po01HistVO>
	 */
	@RequestMapping("po/updateFarmFishHistStart.hdwp")
	@ResponseBody
	public int updateFarmFishHistStart(HttpServletRequest request, Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		return po01Service.updateFarmFishHistStart(egovMap);
	}

	/**
	 * 양식장 최근 이력
	 * @param po01HistVO
	 * @return po01HistVO
	 * @exception Exception
	 */
    @RequestMapping(value="po/farmFishLastHist.hdwp")
	@ResponseBody
	public Po01HistVO farmFishLastHist(HttpServletRequest request, Po01HistVO po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(po01HistVO);
		return po01Service.farmFishLastHist(egovMap);
	}

    /**
	 * 양식장 이력 수정
	 *
	 * @param Po01HistVO
	 * @return List<Po01HistVO>
	 * @throws Exception
	 * @retrun List<Po01HistVO>
	 */
	@RequestMapping("po/farmFishModify.hdwp")
	@ResponseBody
	public int farmFishModify(HttpServletRequest request, Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		return po01Service.farmFishModify(egovMap);
	}

	 /**
	 * 양식장 이력 삭제
	 *
	 * @param Po01HistVO
	 * @return List<Po01HistVO>
	 * @throws Exception
	 * @retrun List<Po01HistVO>
	 */
	@RequestMapping("po/farmFishDelete.hdwp")
	@ResponseBody
	public int farmFishDelete(HttpServletRequest request, Po01HistVO Po01HistVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01HistVO);
		return po01Service.farmFishDelete(egovMap);
	}
	/**
	 * 양식장 상세보기
	 * @param Po01VO
	 * @return Po01VO
	 * @exception Exception
	 */
    @RequestMapping(value="po/farmFishDtl.hdwp")
	@ResponseBody
	public Po01VO farmFishDtl(HttpServletRequest request, Po01VO po01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(po01VO);
		return po01Service.farmFishDtl(egovMap);
	}

    /**
	 * 양식장 삭제
	 *
	 * @param po01VO
	 * @return List<po01VO>
	 * @throws Exception
	 * @retrun List<po01VO>
	 */
	@RequestMapping("po/farmDelete.hdwp")
	@ResponseBody
	public int farmDelete(HttpServletRequest request, Po01VO Po01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(Po01VO);
		return po01Service.farmDelete(egovMap);
	}

}
