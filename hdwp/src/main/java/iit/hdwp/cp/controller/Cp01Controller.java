package iit.hdwp.cp.controller;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.cp.service.Cp01Service;
import iit.hdwp.cp.vo.ComplainVO;
import iit.hdwp.io.vo.TkawyVO;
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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cp01Controller {

	@Autowired
    private Cp01Service cp01Service;

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 컴플레인 현황 페이지 이동
	 * @return "cp/cp0101M"
	 * @exception Exception
	 */
    @RequestMapping(value="cp/cp0101M.hdwp")
    public String cp0101M(HttpServletRequest request,Model model) throws Exception {
    	UserInfoVO UserInfoVO = SessionCheck.getSession(request);
    	boolean auth = true;
    	if(UserInfoVO.getBrofc() == null){
    		auth = false;
    	}
    	model.addAttribute("auth", auth);
        return "/cp/cp0101M";
    }

    /**
	 * 컴플레인 등록 페이지 이동
	 * @return "/cp/cp0101I"
	 * @exception Exception
	 */
    @RequestMapping(value="cp/cp0101I.hdwp")
    public String cp0101I(HttpServletRequest request,Model model, ComplainVO cpVO) throws Exception {
    	boolean auth = true;
    	UserInfoVO UserInfoVO = SessionCheck.getSession(request);
    	if(cpVO.getComplainIdx() == null){
    		cpVO.setReqDeptCd(UserInfoVO.getDeptCd());
    		cpVO.setReqDeptNm(UserInfoVO.getDeptNm());
    		cpVO.setReqUserId(UserInfoVO.getUserId());
    		cpVO.setReqUserNm(UserInfoVO.getUserNm());
    	}else{
    		//if(!cpVO.getReqUserId().equals(UserInfoVO.getUserId())&& !cpVO.getBrofc().equals(UserInfoVO.getBrofc())){
    		//System.err.println("getBrofc:"+cpVO.getBrofc());
    		//System.err.println("getBrofc:"+UserInfoVO.getBrofc());
    		//if(!cpVO.getBrofc().equals(UserInfoVO.getBrofc())){
    		//	System.err.println("getBrofc");
    		//	auth = false;
    		//}
    		//System.err.println("getLabSeYn:"+UserInfoVO.getLabSeYn());
    		if(UserInfoVO.getLabSeYn().equals("Y") || (cpVO.getCreateId()!=null && cpVO.getCreateId().equals(UserInfoVO.getUserId()))){
    			System.err.println("getLabSeYn");
    			auth = true;
    		} else
    			auth = false;
    		//알람해제
			if(Strings.isNotEmpty(cpVO.getAlertId())){
				EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
				egovMap.put("userId", UserInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(egovMap);
			}
    	}
    	model.addAttribute("cpVO", cpVO);
    	model.addAttribute("auth", auth);
    	model.addAttribute("viewMode", cpVO.getViewMode());
    	return "/cp/cp0101I";
    }

    /**
	 * 컴플레인집계
	 * @return "/cp/cp0101T"
	 * @exception Exception
	 */
    @RequestMapping(value="cp/cp0101T.hdwp")
    public String cp0101T(HttpServletRequest request, TkawyVO tkawyVO) throws Exception {
        return "/cp/cp0101T";
    }

    /**
	 * 컴플레인 조회
	 * @param ComplainVO
	 * @return ComplainVO
	 * @exception Exception
	 */
    @RequestMapping(value="cp/selectComplain.hdwp")
	@ResponseBody
	public ComplainVO selectComplain(HttpServletRequest request, ComplainVO cpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
		return cp01Service.selectComplain(egovMap);
	}

    /**
     * 컴플레인 집계
     *
     */
    @RequestMapping("cp/complainCount.hdwp")
 	@ResponseBody
 	public List<ComplainVO> complainCount(HttpServletRequest request, ComplainVO cpVO) throws Exception {
 		EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
 		return cp01Service.complainCount(egovMap);
 	}

    /**
	 * 컴플레인 목록 조회
	 * @param ComplainVO
	 * @return List<ComplainVO>
	 * @exception Exception
	 */
    @RequestMapping(value="cp/selectListComplain.hdwp")
	@ResponseBody
	public List<ComplainVO> selectListComplain(HttpServletRequest request, ComplainVO cpVO,
			@RequestParam(value="claimDiv[]", required=false) List<String> claimDiv) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
		egovMap.put("claimDiv", claimDiv);
		return cp01Service.selectListComplain(egovMap);
	}

    /**
	 * 컴플레인 저장
	 * @return ComplainVO
	 * @exception Exception
	 */
    @RequestMapping(value="cp/saveComplain.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public ComplainVO saveComplain(HttpServletRequest request, @RequestBody ComplainVO cpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return cp01Service.saveComplain(egovMap);
	}
    /**
	 * 컴플레인 삭제
	 * @return Integer
	 * @exception Exception
	 */
    @RequestMapping(value="cp/deleteComplain.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int deleteTkawy(HttpServletRequest request, @RequestBody ComplainVO cpVO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
		return cp01Service.deleteComplain(egovMap);
	}

    @RequestMapping(value="cp/cp0101p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,ComplainVO cpVO) throws Exception {
		model.addAttribute("cpVO", cpVO);
		return "cp/cp0101p";
    }
}
