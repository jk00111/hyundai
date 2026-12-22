package iit.hdwp.in.controller;

import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In02Service;
import iit.hdwp.in.vo.In02VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class In02Controller {

	@Autowired
	private In02Service in02Service;

	@Autowired
	private Cm07Service cm07Service;

	 /**
	 * 법령정보 조회 화면
	 * @return "/in/in0201m"
	 * @exception Exception
	 */
    @RequestMapping(value="in/in0201m.hdwp")
    public String selectLawordLList() throws Exception {
        return "/in/in0201m";

    }

	 /**
	 * 법령정보 등록 화면
	 * @return "/in/in0201i"
	 * @exception Exception
	 */
    @RequestMapping(value="in/in0201i.hdwp")
    public String LawordSave(HttpServletRequest request,Model model, In02VO in02VO) throws Exception {
    	boolean auth = false;
    	String lawInfoIdx = null;
    	System.out.println(1111);
    	if(in02VO.getLawInfoIdx() == null){
    		auth = true;
    	}else{
    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
    		if(in02VO.getCreateId().equals(UserInfoVO.getUserId())
    				 || "Y".equals(UserInfoVO.getLabSeYn()) //연구소
    				 || "EEQA97".equals(UserInfoVO.getDeptCd()) //식품안전실
    				 || "EEAAAR".equals(UserInfoVO.getDeptCd()) //식품안전팀
    				 || "QA700103".equals(UserInfoVO.getDeptCd()) //위생안전파트
    				 || "QA700105".equals(UserInfoVO.getDeptCd()) //품질보증파트
    			 ){
    			auth = true;
    		}
    		lawInfoIdx = in02VO.getLawInfoIdx();

    		//알람해제
			if(Strings.isNotEmpty(in02VO.getAlertId())){
				EgovMap egovMap = CommonUtil.voToEgovMap(in02VO);
				egovMap.put("userId", UserInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(egovMap);
			}

    	}
    	model.addAttribute("auth", auth);
    	model.addAttribute("lawInfoIdx", lawInfoIdx);
    	model.addAttribute("viewMode", in02VO.getViewMode());
        return "/in/in0201i";

    }

    /**
	 * 법령정보 조회
	 *
	 * @param In02VO
	 * @return List<In02VO>
	 * @throws Exception
	 * @retrun List<In02VO>
	*/
	@RequestMapping(value="in/selectLawordList.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public List<In02VO> selectLawordList(HttpServletRequest request,@RequestBody In02VO In02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In02VO);
		System.out.println(egovMap);
		return in02Service.selectLawordList(egovMap);
	}

    /**
	 * 법령정보 등록
	 *
	 * @param In02VO
	 * @return List<In02VO>
	 * @throws Exception
	 * @retrun List<In02VO>
	 */
	@RequestMapping(value="in/lawordSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int lawordSave(HttpServletRequest request, @RequestBody In02VO In02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In02VO);
		return in02Service.lawordSave(egovMap);
	}

	/**
	 * 법령정보 임시저장
	 *
	 * @param In02VO
	 * @return List<In02VO>
	 * @throws Exception
	 * @retrun List<In02VO>
	 */
	@RequestMapping(value="in/lawordSaveTemp.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int lawordSaveTemp(HttpServletRequest request, @RequestBody In02VO In02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In02VO);
		return in02Service.lawordSaveTemp(egovMap);
	}


	/**
	 * 법령정보 상세보기
	 * @param In02VO
	 * @return In02VO
	 * @exception Exception
	 */
    @RequestMapping(value="in/selectLawordDtl.hdwp")
	@ResponseBody
	public In02VO selectLawordDtl(HttpServletRequest request, In02VO in02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in02VO);
		return in02Service.selectLawordDtl(egovMap);
	}

    /**
	 * 법령정보 삭제
	 *
	 * @param In02VO
	 * @return List<In02VO>
	 * @throws Exception
	 * @retrun List<In02VO>
	 */
	@RequestMapping("in/lawordDelete.hdwp")
	@ResponseBody
	public int lawordDelete(HttpServletRequest request, In02VO In02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In02VO);
		return in02Service.lawordDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0201p.hdwp")
    public String apprReject(HttpServletRequest request, Model model ,In02VO in02VO) throws Exception {
		model.addAttribute("in02VO", in02VO);
		return "in/pop/in0201p";
    }
}
