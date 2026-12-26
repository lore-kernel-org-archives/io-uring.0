Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254931;
	b=s73oXIFoGXhUi5/7fxVQdfmRm23Ek1HRhTuGDMJVHf0agGYn6O/yXOcY+GnGL3ZxkEzT
	 cLT3lX9el2LC5dIWeU/jH0HZZZtMqAgQ2K6GG8Grv5tBDinXlncpw8sT1k4Xqg1/KxtQG
	 7+MMm6I+rZWCCj3oNEcc04Zdt2onqOYN8Y5b3xmc/j67jJUGgeN2/0/PFZphszvzyY+0Y
	 IzpGAh+roc7U19myD0FoiHk2jlxFhFPyBUuOh80uJ2VfzRy/qcZUjkpPfdAluAKahQd1Z
	 OfVf6rCna5aErmAJq3WYlWbD6/Vpo+eyz5+c9RNHaqp8g+izSpwpvOE3LzpX6IMulsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
	b=0LpiLVxcCQyWgMY1O7umilsphfPho7dyHmJFJLbs9JTIKk1JLwk28Q5O/Bij7G4jOUdE
	 pxgjI6VqWnwe1wAGLpRppM1TUhyCV9qzsu8fDvAAVpy0OPpXL2Sh1NFisQCHuxfvBkqkm
	 xpe6n5Jx2/Fpwi7wd62+xVc8W3i/qCfNMSl5K1f9cj1CJPfRWFRPy8Wk9rEE4lBDIRrGt
	 lYUNAWC6qP9WqZrQLMT/wiE2/hZj0aZiK49JNKIav9zkVicyPBT57iQRwlZ8g05MSi+Bx
	 ZTe2lZUHRJ0o2G6XQRMco+i+33Ck/nZIboSIoAG2iyik/WEfTsuYzyY9T/0uqDLdZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MOhRVbua;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43928606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43928606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MOhRVbua
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-734e9f2ab98so2333658eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254930; x=1798859730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
        b=MOhRVbuaFEXqgXTAIcvqzPnz2k3Hzww5kYQyDS9Ii/I9eTE02wGBj0h/aEl3KjCvS1
         Ef6GT8YnL58PJRbFES23bAJT8wVXvEhsJ6SIb/Owcoiv94g2O3Na9CpF9hP1CtoSGPA+
         UlZxhdaOFqzSmmEKlIHv1p59WsTYVmCqUML5uvXHLDCh6y00APyCauqoCPNbH2k7+3Ch
         K0QGMYZEnnxN6qqRAobaci/qkIxrJ/9V48iJfGH8G9zV2I6vYliES0a1HWKNjDZFk8II
         eLGIzIdD3vc/iTHMS5Q4nNC3vIMxMzs432wtPE2foiBdB80o3Ral9wMLyDPLi2tuad4U
         h4qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254930; x=1798859730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCpOe+RKYT8fxN0otAePhTwY+INyflEJVjUXbMqt/7g=;
        b=ZlfVdCe0r8eXEoRVcyMOj7Sg0rDnjRCXyqVdQXSysY3JLkyjDdvV04B6Vu2R+Ff0fN
         DvhTX+AXifSjIQ+SqQAFPJNDHtWKswkIwoGVA6ZrOFGX3OJzCicpfdrl9Rcreo12QwtB
         /QHPDbeUy2Sk5sFYwgGN0bWQKwBpL1IUUvloGzuKX7Yz3aCqbr4adEWPO7s3oyWPdDJ/
         G2I/pOHmenthzhulR+qZclX7Q4RBe6Ra7KI0BuohZHwDZGa4dazso4qarL4AN+ljMkgS
         mj+Y3Ho5tvjBGOg9Mdr+PzlaVV84XTjHZqAtHXZ3lt5cuiEYgk4pjV0FXDRWWn3EMmwQ
         KYsA==
X-Gm-Message-State: AB4q+uE7rs371O1J308+U5zdf3MvfB0JGVNXBVs+AnHTdS745lvqVPSE
	7t6JinYh3omQZKVefV7n32U6eGyIHfcJYaLoSKSvVCde3r7vxVvu/wS4czWpHl6TLpNXwzGB1L6
	AmPdgn8E=
X-Gm-Gg: AZFdTZc6D0f847QFDnsOB1c/SDDZvzaEc6mT2PTzBGcdGWsHJtK1VeKeX6vMfqiLBPJ
	BhYtXtjb6kLtATUIi7SXWAm4IvZkSOBnfROtFFXm/e6GYYCc0mL05XuKjtTHcjgY+53kS69Hz7O
	Ve9XWcKeRpf+B/EnUJlMhgM5JANlY2F87N2EXUp4ySVuZiux4GPsHJoBpV47hEY0OqRUv0qhLWi
	a79a/doAyhrYtybZlUCCNl2/jWAQKtDjas1eoH+497+93ZWy3FYzy1++Mcno43GJh98Y2fGB9Mq
	KQoKkkvWeQ7wbBVZQO9L2+vT1yktJs3tL/q0Ttp/N1hYK19IePSl1gM47JJNv/dY+SX5fcF6Jyt
	fgensRwGvv/QYZx7hcPmjc+G37fyZXT4B8m68NDjXGKqWgoHNjuP8uXa6skp+zAMg+RHU+JWvE/
	22skCbJrfNMlD4bFpppjbEK+GYydV0qAtHMacInd5iw12kLl4+bSl0ZgG4LpSOr5WMyYX44tm8b
	ej8YH4S0ThFl5D3mnrGv6oSSDcOou3uYsvTwmm/p9N7/2lGXAGpFjJuvbqDdas5jsLzyRtFxwCp
	wlARyEN54HEXmSf/7tqCse5o9EHMuh3yMfF0nq/hBTAWYvaCJOJyQcHhJD0rnqMy9z55tSayJUc
	MvK0I4DivSXvcdLakc2L4UBFGEzXI6g5c7VSQFKVmhwtMw4LsXsSJm17KwA==
X-Received: by 2002:a05:6820:161f:b0:716:d48a:ee93 with SMTP id 006d021491bc7-73ac696224amr10413613eaf.61.1798254930271;
        Fri, 25 Dec 2026 19:15:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 03/17] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:15:05 +0000
Message-ID: <20261226031519.3145372-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 25fa32ab10f1..de16b23368c0 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -43,7 +43,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -104,7 +109,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

