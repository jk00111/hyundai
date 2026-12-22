package iit.hdwp.in.controller;

import iit.hdwp.in.service.In06Service;
import iit.hdwp.in.vo.In06VO;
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
public class in06Controller {
	@Autowired
	private In06Service in06Service;

	  /**
		 * 관리지침 조회화면
		 * @return "/in/in0601m"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0601m.hdwp")
	    public String selectGudlList() throws Exception {
	        return "/in/in0601m";

	    }

	    /**
		 * 관리지침 등록화면
		 * @return "/in/in0601i"
		 * @exception Exception
		 */
	    @RequestMapping(value="in/in0601i.hdwp")
	    public String GudlSave(HttpServletRequest request,Model model, In06VO in06VO) throws Exception {
	    	boolean auth = false;
	    	String mngGudlIdx = null;
	    	if(in06VO.getMngGudlIdx() == null){
	    		auth = true;
	    	}else{
	    		UserInfoVO UserInfoVO = SessionCheck.getSession(request);
	    		if(in06VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())) {
	    			auth = true;
	    		}
	    		mngGudlIdx = in06VO.getMngGudlIdx();
	    	}
	    	model.addAttribute("auth", auth);
	    	model.addAttribute("mngGudlIdx", mngGudlIdx);
	    	model.addAttribute("viewMode", in06VO.getViewMode());
	        return "/in/in0601i";

	    }

	    /**
		 * 관리지침 조회
		 *
		 * @param In06VO
		 * @return List<In06VO>
		 * @throws Exception
		 * @retrun List<In06VO>
		*/
		@RequestMapping("in/selectGudlList.hdwp")
		@ResponseBody
		public List<In06VO> selectGudlList(HttpServletRequest request, In06VO In06VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(In06VO);
			UserInfoVO userInfoVO = SessionCheck.getSession(request);
			egovMap.put("labSeYn", userInfoVO.getLabSeYn());
			egovMap.put("userId", userInfoVO.getUserId());
			return in06Service.selectGudlList(egovMap);
		}
		/**
		 * 관리지침 등록
		 *
		 * @param In06VO
		 * @return List<In06VO>
		 * @throws Exception
		 * @retrun List<In06VO>
		*/
		@RequestMapping(value="in/gudlSave.hdwp", method=RequestMethod.POST)
		@ResponseBody
		public int gudlSave(HttpServletRequest request, @RequestBody In06VO in06VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(in06VO);
			return in06Service.gudlSave(egovMap);
		}

		 /**
		 * 관리지침 삭제
		 *
		 * @param In06VO
		 * @return List<In06VO>
		 * @throws Exception
		 * @retrun List<In06VO>
		 */
		@RequestMapping("in/gudlDelete.hdwp")
		@ResponseBody
		public int gudlDelete(HttpServletRequest request, In06VO In06VO) throws Exception {
			//System.out.println("1223");
			EgovMap egovMap = CommonUtil.voToEgovMap(In06VO);
			return in06Service.gudlDelete(egovMap);
		}

		/**
		 * 관리지침 상세보기
		 * @param In06VO
		 * @return In06VO
		 * @exception Exception
		 */
	    @RequestMapping(value="in/selectGudl.hdwp")
		@ResponseBody
		public In06VO selectGudl(HttpServletRequest request, In06VO in06VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(in06VO);
			return in06Service.selectGudl(egovMap);
		}

}
