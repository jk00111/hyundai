package iit.hdwp.ra.controller;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.ra.service.Ra04Service;
import iit.hdwp.ra.vo.ArReqCmtVO;
import iit.hdwp.ra.vo.Ra04VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.HashMap;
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
public class Ra04Controller {

	@Autowired
	private Ra04Service ra04Service;

    /**
     * @Method ra0401M
     * @Date 2016. 6. 9.
     * @Writter Administrator
     * @EditHistory
     *
     * @Discript
     * 정기안전성검사 페이지 이동
     * @return String
     */
    @RequestMapping(value="ra/ra0401M.hdwp")
    public String ra0401M(HttpServletRequest request,Model model) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	model.addAttribute("userInfoVO", userInfoVO);
        return "/ra/ra0401M";

    }

    @RequestMapping(value="ra/ra0401P.hdwp")
    public String ra0401P(HttpServletRequest request, Model model, ArReqCmtVO arReqCmtVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqCmtVO);
		ArReqCmtVO reqCmtVO = ra04Service.selectReqCmt(egovMap);
		model.addAttribute("reqCmtVO", reqCmtVO);
		model.addAttribute("reqNo", arReqCmtVO.getReqNo());
    	return "/ra/pop/ra0401P";
    }

    @RequestMapping(value="/ra/updateReqCmt.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public ArReqCmtVO updateReqCmt(HttpServletRequest request, @RequestBody ArReqCmtVO arReqCmtVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqCmtVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		ra04Service.updateReqCmt(egovMap);
		return arReqCmtVO;
	}

   	/**
   	 * @Method selectListReqRst
   	 * @Date 2016. 6. 9.
   	 * @Writter Administrator
   	 * @EditHistory
   	 *
   	 * @Discript
   	 * 정기안전성검사 의뢰조회
   	 * @return List<Ra04VO>
   	 */
   	@RequestMapping("ra/selectListReqRst.hdwp")
   	@ResponseBody
   	public List<Ra04VO> selectListReqRst(HttpServletRequest request, Ra04VO Ra04VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Ra04VO);
   		System.out.println(Ra04VO.getBrofc());
   		return ra04Service.selectListReqRst(egovMap);
   	}

   	/**
   	 * @Method selectListSmpRst
   	 * @Date 2016. 6. 9.
   	 * @Writter Administrator
   	 * @EditHistory
   	 *
   	 * @Discript
   	 * 정기안전성검사 시료조회
   	 * @return List<EgovMap>
   	 */
   	@RequestMapping("ra/selectListSmpRst.hdwp")
   	@ResponseBody
   	public List<EgovMap> selectListSmpRst(HttpServletRequest request, @RequestBody HashMap<String, Object> map) throws Exception {
   		EgovMap egovMap = new EgovMap();
   		egovMap.putAll(map);
   		return ra04Service.selectListSmpRst(egovMap);
   	}

   	/**
   	 * @Method selectListItmRst
   	 * @Date 2016. 6. 9.
   	 * @Writter Administrator
   	 * @EditHistory
   	 *
   	 * @Discript
   	 * 정기안정성검사 항목조회
   	 * @return List<EgovMap>
   	 */
   	@RequestMapping("ra/selectListItmRst.hdwp")
   	@ResponseBody
   	public List<EgovMap> selectListItmRst(HttpServletRequest request, @RequestBody HashMap<String, Object> map) throws Exception {
   		EgovMap egovMap = new EgovMap();
   		egovMap.putAll(map);
   		return ra04Service.selectListItmRst(egovMap);
   	}

 	@RequestMapping("ra/selectListItmRst2.hdwp")
   	@ResponseBody
   	public List<EgovMap> selectListItmRst2(HttpServletRequest request, @RequestBody HashMap<String, Object> map) throws Exception {
   		EgovMap egovMap = new EgovMap();
   		egovMap.putAll(map);
   		return ra04Service.selectListItmRst2(egovMap);
   	}

}
