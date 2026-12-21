package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.rs.service.Rs07Service;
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
public class Rs07Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs07Service rs07Service;

	/**
	 * 표준품 정보 화면 이동
	 * @return "/rs/rs0701M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0701M.lims")
    public String rs0701M(Model model, Rs10VO rs10VO) throws Exception {
    	model.addAttribute("rs10VO", rs10VO);
        return "/rs/rs0701M";
    }
    /**
	 * 표준품 단품명 조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsRfsdInfoLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs10VO> selectRsRfsdInfoLst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs07Service.selectRsRfsdInfoLst(map);
    }
    /**
	 * 표준품 그룹1 콤보 조회
	 * @return List<CodeVO>
	 * @exception Exception
	 */
    @RequestMapping("rs/rsRfsdGrup1Combo.lims")
    @ResponseBody
    public List<CodeVO> rsRfsdGrup1Combo(Model model, CodeVO codeVO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(codeVO);
        return rs07Service.rsRfsdGrup1Combo(map);
    }
    /**
	 * 표준품 그룹2 콤보 조회
	 * @return List<CodeVO>
	 * @exception Exception
	 */
    @RequestMapping("rs/rsRfsdGrup2Combo.lims")
    @ResponseBody
    public List<CodeVO> rsRfsdGrup2Combo(Model model, CodeVO codeVO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(codeVO);
        return rs07Service.rsRfsdGrup2Combo(map);
    }
    /**
	 * 표준품 중간점검 이력 조회
	 * @return List<Rs10VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRsRfsdChekLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<Rs10VO> selectRsRfsdChekLst(Model model, @RequestBody Rs10VO rs10VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs10VO);
        return rs07Service.selectRsRfsdChekLst(map);
    }
}
