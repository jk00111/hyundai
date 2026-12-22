package iit.hdwp.in.controller;

import iit.hdwp.in.service.In08Service;
import iit.hdwp.in.vo.In08VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class In08Controller {
	@Autowired
	private In08Service in08Service;
		/*관리지침 메뉴 새로 생성 211124*/
	  /**
		 * 관리지침 조회화면
		 * @return "/in/in0801m"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0801m.hdwp")
	    public String selectGudlList() throws Exception {
	        return "/in/in0801m";

	    }

	    /**
		 * 관리지침 등록화면
		 * @return "/in/in0801i"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0801i.hdwp")
	    public String GudlSave(HttpServletRequest request,Model model, In08VO in08VO) throws Exception {
	    	boolean auth = false;
	    	String mngGudlIdx = null;
	    	if(in08VO.getMngGudlIdx() == null){
	    		auth = true;
	    	}else{
	    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
	    		if(in08VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())) {
	    			auth = true;
	    		}
	    		mngGudlIdx = in08VO.getMngGudlIdx();
	    	}
	    	model.addAttribute("auth", auth);
	    	model.addAttribute("mngGudlIdx", mngGudlIdx);
	    	model.addAttribute("viewMode", in08VO.getViewMode());
	        return "/in/in0801i";

	    }

	    /**
		 * 관리지침 조회
		 *
		 * @param In08VO
		 * @return List<In08VO>
		 * @throws Exception
		 * @retrun List<In08VO>
		*/
		@RequestMapping("in/in08selectGudlList.hdwp")
		@ResponseBody
		public List<In08VO> selectGudlList(HttpServletRequest request, In08VO In08VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(In08VO);
			UserInfoVO userInfoVO = SessionCheck.getSession(request);
			egovMap.put("labSeYn", userInfoVO.getLabSeYn());
			egovMap.put("userId", userInfoVO.getUserId());
			return in08Service.selectGudlList(egovMap);
		}
		/**
		 * 관리지침 등록
		 *
		 * @param In08VO
		 * @return List<In08VO>
		 * @throws Exception
		 * @retrun List<In08VO>
		*/
		@RequestMapping(value="in/in08gudlSave.hdwp", method=RequestMethod.POST)
		@ResponseBody
		public int gudlSave(HttpServletRequest request, @RequestBody In08VO in08VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(in08VO);
			return in08Service.gudlSave(egovMap);
		}

		 /**
		 * 관리지침 삭제
		 *
		 * @param In08VO
		 * @return List<In08VO>
		 * @throws Exception
		 * @retrun List<In08VO>
		 */
		@RequestMapping("in/in08gudlDelete.hdwp")
		@ResponseBody
		public int gudlDelete(HttpServletRequest request, In08VO In08VO) throws Exception {
			//System.out.println("1223");
			EgovMap egovMap = CommonUtil.voToEgovMap(In08VO);
			return in08Service.gudlDelete(egovMap);
		}

		/**
		 * 관리지침 상세보기
		 * @param In08VO
		 * @return In08VO
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in08selectGudl.hdwp")
		@ResponseBody
		public In08VO selectGudl(HttpServletRequest request, In08VO in08VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(in08VO);
			return in08Service.selectGudl(egovMap);
		}

}
