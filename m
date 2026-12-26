Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254927;
	b=uE1W0QQJ4otw1IowEJpuRTuQETolg4A10cGYmk+J6lq6avZYEO7Sq/2ULsO4mF5cwGD1
	 9SCeAdVABmIAamSONbWxQBMpj/d8HmBLgU6bjspKHU36AihyrtYNobnnZvYHykK+6S3rD
	 1gkElPBYSMuMt5ICf6WX98Fb2RCIhUF+pmYg7QkeZquSacK8sa6or1SrVuNJGzfwezsHn
	 7lsfWLjcaYOcRZqH49lISzvlATZ5H5RXGiZ5LnKyXABU64qlxRvXZ5AGL2REqfrxL2fz9
	 Eur76Hanqwk6HsBT5mh+Of8H8T1Sv/4D/pso37w9JCV924aSjhm/PShlOPJ2XUEEh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
	b=tBDiD2F4ux8VdRCXAojrxmyHydRkJPHqO16KxVQS6vMRBNtU1a00NvWILhglcnueAfiV
	 KaQMbPO2IZwIJ/rBZ+e/2UTIW3XMuwHAh1saAiMepK8g4e1wHP+wUBQgWFp1VlLXL3M91
	 Dcg2QKNcZorsjZsSbVdgDU9kemsAP1rdRQ6rZ0k1oxGXz7Wg19kePjOR4AfinMkrBU88d
	 ut6MCrnqi3y3Tgz2b1GtbqbtByT0hRV2gmvtbPQx1oUUfQLcyEfRRIACuiGsK9DluXnuK
	 IeCbbUIRhe1AiX3xLJChU4FAQ2HzcP2SO7PSvLc0cGoP8cGTeZ4ctpyDooCkFh+r3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aFpL4mRA;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42462606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42462606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aFpL4mRA
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so4288114eaf.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254925; x=1798859725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
        b=aFpL4mRACk2esTzAR1A2dQZgxnENns1F2qK28Z2xJ+hMaezRNQR8QqlIeJddSCMj85
         RsvmnpYiBdSVuu3q1qJvkO5BZqxSzX4mM00buPYLUU1ESBEW7j1Cq4gxkyqrBPS7bSyU
         aFydaoyoLXbnO0G99f/SPwq32Yhjtrhe06EdogtfcupzDb0CKtL7hZg/4fBOhkYHKwp0
         bMN9Ues3DLKsUX5jL2YNgbORwtoavQyT5zFcEQQni34xdw6jVvuWJ3BskzWV3KnZhQxS
         wIT8eIGQO/W5D9SVIdyKU747N22CZRIgSqh0RtPz5PThukC7qpSrxRt8wMtQpG+m6eem
         F9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254925; x=1798859725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqq3yS1m7AId1kwMhlO08VXTFdB84pIqNFyPLZ1X/ts=;
        b=LDUED6sg99w/aUSRTuml/7O/4lcHw1gFTe+f9L300xR874kxM8wXLR8L8nBmjufB9R
         hw4Uur3v/ja0VHFfQINLnNoYrPxb1QfimNml4mZHpW62UCrSwjDTuluOLpbwZeM8eCkT
         Ky4O1Mt5ZKOfO9bg6CTRa+UVQRI9yoh4eVaa3q2MyiYBx7xKLP6pAoFwUD6q36nHj0U2
         FB7VBWo2AkFA11E8yhu1I1k+Jh9uymYn3RR9JGT0EaPq2MxyaAenVvseRlzZI3YyU6BC
         Y+CIGWkrgwiTdq4IVzfNTPAAlQIvSTdHYrJ/4drCg+wOGqtAxBXSmoyPJPhttHCKHpid
         W7KA==
X-Gm-Message-State: AB4q+uEu8DoZywoZB0QG9EnxAm6vGeJKcBSiVxY/6iBRNJTUngksHVdQ
	9yW+FcVWYjjy7oJFfRPQKR/6b6PDVDXvbqhqLSj77GlnJui1CYrsGfSZ+NzbJj0220U8tZ4oRwE
	hmWOMM1M=
X-Gm-Gg: AZFdTZdEMimhk/32k+vZKyD3r0bjBp4medGth7dtmBf2GR/9sUT0uxhu/8Dk9exh9HH
	4vVR3o1azNFnKFaPL+dS2m2mO69qhNVfTtTF1ZDHbRGvKCnKHU10zYYdTRao5F5+I3YyhDQF1YE
	CwVuAm5wG07h+lvK/0mhW7mrs+S697EGClyA2MmLBck0/tJf6KMNssHLkcsFNUpUnjWnt3uz2ch
	y2Kii/9m/b/ZPK+kOCIRtTk3rfSFanInZDKAtB4Qq+tt+YQLWwsmHGjLYKzuUP2pr1ahIwAddTY
	oNPM8b1GxptsG5uS7c7C2Iiv2G7qf9KvvWB84ek6Nc3XMFRD6VaeLHTP0Ivh7svTsnFvOqryduq
	7Y+dYPrZULyJ6IrZihzXY6zvRPmUM675KuzoMASyBuUekAywcVHlIxZcnGgqifsj4jsOw5kfyyY
	UMSJeueSrSwnpLj59zDClTHLlfiqBoHj4or1JisMD99Aw8nheWDs+QshjNuFpZKscZwoXflfVdp
	CTXnFLNqqX1YBHY6Sbgdgm+3vWgi16RPgqzS8YP6A4ZRCFKphYq9PXUaLgwRuV7ae83RErXSlFW
	oqj3bD2Ah4pwwVEEbqR8s1fiAugaIYVsuNcWVBTh22MzMQq9RV3utmRR4ZbsC/KXYeVrd92QKKA
	rwpncf+IUYGPAPGWLtnjRJsXBm+YrkV4X72SR/onqDJGeL3akj2b+mOcIyg==
X-Received: by 2002:a05:6820:60a:b0:6fb:b922:8d30 with SMTP id 006d021491bc7-73abd9e0fc3mr11400626eaf.2.1798254925374;
        Fri, 25 Dec 2026 19:15:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/17] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:15:03 +0000
Message-ID: <20261226031519.3145372-2-axboe@kernel.dk>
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

Commit d7b3d59c8d1e1db3ab5461d81f86dbf4f1dae075 upstream.

The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
online and clear it when it goes offline, if the io-wq has a worker at
that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
cpuset to new workers"), that mask is the affinity registered with
IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
the affinity:

- A CPU that comes online is added to the registered mask. With CPUs
  0-1 registered, after CPU 3 goes offline and online, a new worker has
  Cpus_allowed_list 0-1,3. Suspend to RAM does this to every non-boot
  CPU.

- A CPU that goes offline while the io-wq has a worker, and comes back
  when it has none, is left out of the mask, registered or not.

The callbacks date from when io-wq had one mask per NUMA node, started
from cpumask_of_node(). The mask now starts from cpu_possible_mask and
needs no update on hotplug. Remove the callbacks.

Fixes: 0e03496d1967 ("io-wq: use private CPU mask")
Cc: stable@vger.kernel.org # 6.6.x: 0659e44ce739: io_uring/io-wq: apply the current cpuset to new workers
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104926.1213768-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 0d74e365d54a..1c8d9a4f3fcf 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -12,7 +12,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -122,8 +121,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -135,8 +132,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1417,12 +1412,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	ret = cpuhp_state_add_instance_nocalls(io_wq_online, &wq->cpuhp_node);
-	if (ret) {
-		put_task_struct(wq->task);
-		goto err;
-	}
-
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1502,7 +1491,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1517,49 +1505,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
 	io_wq_destroy(wq);
 }
 
-struct online_data {
-	unsigned int cpu;
-	bool online;
-};
-
-static bool io_wq_worker_affinity(struct io_worker *worker, void *data)
-{
-	struct online_data *od = data;
-
-	if (od->online)
-		cpumask_set_cpu(od->cpu, worker->wq->cpu_mask);
-	else
-		cpumask_clear_cpu(od->cpu, worker->wq->cpu_mask);
-	return false;
-}
-
-static int __io_wq_cpu_online(struct io_wq *wq, unsigned int cpu, bool online)
-{
-	struct online_data od = {
-		.cpu = cpu,
-		.online = online
-	};
-
-	rcu_read_lock();
-	io_wq_for_each_worker(wq, io_wq_worker_affinity, &od);
-	rcu_read_unlock();
-	return 0;
-}
-
-static int io_wq_cpu_online(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, true);
-}
-
-static int io_wq_cpu_offline(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, false);
-}
-
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 {
 	cpumask_var_t allowed_mask;
@@ -1626,16 +1571,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
 	return 0;
 }
-
-static __init int io_wq_init(void)
-{
-	int ret;
-
-	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN, "io-wq/online",
-					io_wq_cpu_online, io_wq_cpu_offline);
-	if (ret < 0)
-		return ret;
-	io_wq_online = ret;
-	return 0;
-}
-subsys_initcall(io_wq_init);
-- 
2.55.0

