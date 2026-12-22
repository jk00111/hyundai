package iit.hdwp.in.controller;

import iit.hdwp.in.service.In03Service;
import iit.hdwp.in.vo.In03VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class In03Controller {
	@Autowired
	private In03Service in03Service;

	 /**
		 * 법령정보자료실 조회 화면
		 * @return "/in/in0301m"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0301m.hdwp")
	    public String selectLawordDtaLList() throws Exception {
	        return "/in/in0301m";

	    }

		 /**
		 * 법령정보자료실 등록 화면
		 * @return "/in/in0301i"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0301i.hdwp")
	    public String LawordDtaSave(HttpServletRequest request,Model model, In03VO in03VO) throws Exception {
	    	boolean auth = false;
	    	String lawordDtaIdx = null;
	    	if(in03VO.getLawordDtaIdx() == null){
	    		auth = true;
	    	}else{
	    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
	    		if(in03VO.getCreateId().equals(UserInfoVO.getUserId())
	    				 || "Y".equals(UserInfoVO.getLabSeYn()) //연구소
	    				 || "EEQA97".equals(UserInfoVO.getDeptCd()) //식품안전실
	    				 || "EEAAAR".equals(UserInfoVO.getDeptCd()) //식품안전팀
	    				 || "QA700103".equals(UserInfoVO.getDeptCd()) //위생안전파트
	    				 || "QA700105".equals(UserInfoVO.getDeptCd()) //품질보증파트
	    				){
	    			auth = true;
	    		}
	    		lawordDtaIdx = in03VO.getLawordDtaIdx();
	    	}
	    	model.addAttribute("auth", auth);
	    	model.addAttribute("lawordDtaIdx", lawordDtaIdx);
	    	model.addAttribute("viewMode", in03VO.getViewMode());
	        return "/in/in0301i";

	    }

	    /**
		 * 법령정보자료실 상세보기 화면
		 * @return "/in/in0301d"
		 * @exception Exception
		 */
	    @RequestMapping("in/in0301d.hdwp")
	    public String in03(HttpServletRequest request,Model model, In03VO in03VO) throws Exception {

	    	model.addAttribute("in03VO", in03VO);
	        return "/in/in0301d";

	    }

	    /**
		 * 법령정보 조회
		 *
		 * @param In03VO
		 * @return List<In03VO>
		 * @throws Exception
		 * @retrun List<In03VO>
		*/
		@RequestMapping("in/selectLawordDtaList.hdwp")
		@ResponseBody
		public List<In03VO> selectLawordDtaList(HttpServletRequest request, In03VO In03VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(In03VO);
			System.out.println(egovMap);
			return in03Service.selectLawordDtaList(egovMap);
		}

	    /**
		 * 법령정보 등록
		 *
		 * @param In03VO
		 * @return List<In03VO>
		 * @throws Exception
		 * @retrun List<In03VO>
		 */
		@RequestMapping("in/lawordDtaSave.hdwp")
		@ResponseBody
		public int lawordDtaSave(HttpServletRequest request, In03VO In03VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(In03VO);
			return in03Service.lawordDtaSave(egovMap);
		}

		/**
		 * 법령정보자료실 상세보기
		 * @param In03VO
		 * @return In03VO
		 * @exception Exception
		 */
	    @RequestMapping(value="in/selectLawordDta.hdwp")
		@ResponseBody
		public In03VO selectLawordDta(HttpServletRequest request, In03VO in03VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(in03VO);
			return in03Service.selectLawordDta(egovMap);
		}

		 /**
		 * 법령정보자료실 삭제
		 *
		 * @param In03VO
		 * @return List<In03VO>
		 * @throws Exception
		 * @retrun List<In03VO>
		 */
		@RequestMapping("in/lawordDtaDelete.hdwp")
		@ResponseBody
		public int lawordDtaDelete(HttpServletRequest request, In03VO In03VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(In03VO);
			return in03Service.lawordDtaDelete(egovMap);
		}

}
