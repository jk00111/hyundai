package iit.hdwp.in.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In04Service;
import iit.hdwp.in.vo.In04VO;
import iit.hdwp.mn.vo.UserInfoVO;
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
public class In04Controller {

	@Autowired
	private In04Service in04Service;

	@Autowired
	private Cm07Service cm07Service;

	 /**
	 * 교육자료
	 * @return "/in/in0401m"
	 * @exception Exception
	 */
    @RequestMapping("in/in0401m.hdwp")
    public String in0401m(HttpServletRequest request, Model model) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	model.addAttribute("labSeYn", userInfoVO.getLabSeYn());
    	model.addAttribute("userId", userInfoVO.getUserId());
    	return "/in/in0401m";

    }
    /**
	 * 교육자료
	 * @return "/in/in0401i"
	 * @exception Exception
	 */
    @RequestMapping(value="in/in0401i.hdwp")
    public String EdcSave(HttpServletRequest request, Model model, In04VO edcVO) throws Exception {
    	boolean auth = false;
    	String edcDtaIdx = null;
    	if (edcVO.getEdcDtaIdx() == null) {
			auth = true;
		}else{

			UserInfoVO UserInfoVO = SessionCheck.getSession(request);
			System.out.println(edcVO.getCreateId());
			if (edcVO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())) {
				System.out.println(1111);
				auth = true;
			}

		}
    	model.addAttribute("auth", auth);
    	model.addAttribute("viewMode", edcVO.getViewMode());
    	model.addAttribute("edcDtaIdx", edcVO.getEdcDtaIdx());
    	return "/in/in0401i";
    }

    /**
	 * 교육자료 목록 조회
	 *
	 * @param In04VO
	 * @throws Exception
	 * @retrun List<In04VO>
	*/
	@RequestMapping("in/selectEdcList.hdwp")
	@ResponseBody
	public List<In04VO> selectEdcList(HttpServletRequest request, In04VO In04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In04VO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("labSeYn", userInfoVO.getLabSeYn());
		egovMap.put("userId", userInfoVO.getUserId());
		return in04Service.selectEdcList(egovMap);
	}

	/**
	 * 교육자료 조회
	 *
	 * @param In04VO
	 * @return In04VO
	 * @throws Exception
	 * @retrun In04VO
	*/
	@RequestMapping("in/selectEdc.hdwp")
	@ResponseBody
	public In04VO selectEdc(HttpServletRequest request, In04VO In04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In04VO);
		return in04Service.selectEdc(egovMap);
	}

    /**
	 * 교육자료 저장
	 *
	 * @param In04VO
	 * @return List<In04VO>
	 * @throws Exception
	 * @retrun List<In04VO>
	 */
	@RequestMapping(value="in/edcSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int edcSave(HttpServletRequest request,@RequestBody In04VO In04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In04VO);
		return in04Service.edcSave(egovMap);
	}

    /**
	 * 공개여부 변경(결재진행중에)
	 *
	 * @param In04VO
	 * @return List<In04VO>
	 * @throws Exception
	 * @retrun List<In04VO>
	 */
	@RequestMapping(value="in/edcOpenYnReSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int edcOpenYnReSave(HttpServletRequest request,@RequestBody In04VO In04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In04VO);
		return in04Service.edcOpenYnReSave(egovMap);
	}

	/**
	 * 교육자료 상세보기
	 * @param In04VO
	 * @return In04VO
	 * @exception Exception
	 */
    @RequestMapping(value="in/selectEdcDtl.hdwp")
	@ResponseBody
	public In04VO selectEdcDtl(HttpServletRequest request, In04VO in04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in04VO);
		return in04Service.selectEdcDtl(egovMap);
	}
    /**
	 * 교육자료 삭제
	 *
	 * @param In04VO
	 * @return List<In04VO>
	 * @throws Exception
	 * @retrun List<In04VO>
	 */
	@RequestMapping("in/edcDelete.hdwp")
	@ResponseBody
	public int edcDelete(HttpServletRequest request, In04VO in04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in04VO);
		return in04Service.edcDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0401p.hdwp")
    public String apprRejectEdc(HttpServletRequest request, Model model ,In04VO in04VO) throws Exception {
		model.addAttribute("in04VO", in04VO);
		return "in/pop/in0401p";
    }
}
