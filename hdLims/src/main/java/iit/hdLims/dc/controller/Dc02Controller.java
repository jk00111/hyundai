package iit.hdLims.dc.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.dc.service.Dc02Service;
import iit.hdLims.dc.vo.Dc02VO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Dc02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc02Service dc02Service;

	/**
	 * 내부심사 화면 이동
	 * @return "/dc/dc0201M"
	 * @exception Exception
	 */
    @RequestMapping("dc/dc0201M.lims")
    public String dc0101M(Model model, Dc02VO dc02VO) throws Exception {
    	model.addAttribute("dc02VO", dc02VO);
        return "/dc/dc0201M";
    }
    /**
	 * 내부심사 조회
	 * @return List<Dc02VO>
	 * @exception Exception
	 */
    @RequestMapping("dc/selectDcJudgeLst.lims")
    @ResponseBody
    public List<Dc02VO> selectDcJudgeLst(HttpServletRequest request, Model model, Dc02VO dc02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc02VO);
    	UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
        return dc02Service.selectDcJudgeLst(map);
    }
    /**
	 * 내부심사 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("dc/dc0201Msave.lims")
    @ResponseBody
    public int dc0201Msave(Model model, Dc02VO dc02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc02VO);
        return dc02Service.dc0201Msave(map);
    }
    /**
	 * 내부심사 승인요청
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping("dc/dc0201Mconfirm.lims")
    @ResponseBody
    public int dc0201Mconfirm(Model model, Dc02VO dc02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc02VO);
        return dc02Service.dc0201Mconfirm(map);
    }
    /**
	 * 내부심사 삭제
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="dc/dc0201Mdel.lims", method=RequestMethod.POST)
    @ResponseBody
    public int dc0201Mdel(Model model, @RequestBody Dc02VO dc02VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(dc02VO);
        return dc02Service.dc0201Mdel(map);
    }
}
