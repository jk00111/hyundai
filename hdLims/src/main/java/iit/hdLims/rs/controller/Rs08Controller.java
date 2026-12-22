package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.rs.service.Rs08Service;
import iit.hdLims.rs.vo.Rs10VO;
import iit.hdLims.util.CommonUtil;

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
public class Rs08Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs08Service rs08Service;

	/**
	 * 표준품 중간점검 화면 이동
	 * @return "/rs/rs0801M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0801M.lims")
    public String rs0801M(Model model, Rs10VO rs10VO) throws Exception {
    	model.addAttribute("rs10VO", rs10VO);
        return "/rs/rs0801M";
    }
    /**
	 * 표준품 추가 팝업 화면 이동
	 * @return "/rs/pop/rs0801P"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0801P.lims")
    public String rs0801P(Model model, Rs10VO rs10VO) throws Exception {
    	model.addAttribute("rs10VO", rs10VO);
        return "/rs/pop/rs0801P";
    }
    /**
	 * 중간점검 저장
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/saveRsRfsdChckLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public int saveRsRfsdChckLst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs08Service.saveRsRfsdChckLst(map);
    }
    /**
	 * 선택된 표준품 목록 조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRsRfsdChckLst.lims")
    @ResponseBody
    public List<Rs10VO> selectRsRfsdChckLst(Model model, Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs08Service.selectRsRfsdChckLst(map);
    }
    /**
	 * 중간점검 승인요청
	 * @return int
	 * @exception Exception
	 */
    @RequestMapping(value="rs/confirmRsRfsdChck.lims", method=RequestMethod.POST)
    @ResponseBody
    public int confirmRsRfsdChck(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs08Service.confirmRsRfsdChck(map);
    }
}
